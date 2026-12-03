-- Register bioinformatics filetypes
vim.filetype.add({
  extension = {
    fa = "fasta",
    fasta = "fasta",
    fna = "fasta",
    faa = "fasta",
    ffn = "fasta",
    frn = "fasta",
    fq = "fastq",
    fastq = "fastq",
    bed = "bed",
    bedgraph = "bed",
    narrowPeak = "bed",
    broadPeak = "bed",
    gff = "gff",
    gff3 = "gff",
    gtf = "gff",
    sam = "sam",
    vcf = "vcf",
  },
})

-- Custom syntax highlighting for bioinformatics formats
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("BioinformaticsSyntax", { clear = true }),
  pattern = { "fasta", "fastq", "bed", "gff", "sam", "vcf" },
  callback = function(ev)
    local ft = vim.bo[ev.buf].filetype
    vim.cmd("syntax clear")

    if ft == "fasta" then
      vim.cmd([[
        syntax match BioHeader "^>.*$"
        syntax match BioNucA "[Aa]"
        syntax match BioNucT "[TtUu]"
        syntax match BioNucG "[Gg]"
        syntax match BioNucC "[Cc]"
        syntax match BioGap "[-Nn]"
        highlight default link BioHeader Title
        highlight default link BioNucA String
        highlight default link BioNucT Number
        highlight default link BioNucG Function
        highlight default link BioNucC Type
        highlight default link BioGap Comment
      ]])
    elseif ft == "fastq" then
      vim.cmd([[
        syntax match BioFastqHeader "^@.*$"
        syntax match BioFastqPlus "^+.*$"
        highlight default link BioFastqHeader Title
        highlight default link BioFastqPlus Comment
      ]])
    elseif ft == "bed" or ft == "gff" then
      vim.cmd([[
        syntax match BioComment "^#.*$"
        syntax match BioChrom "^\S\+"
        syntax match BioNumber "\<\d\+\>"
        syntax match BioStrand "\t[+-]\t"
        highlight default link BioComment Comment
        highlight default link BioChrom Function
        highlight default link BioNumber Number
        highlight default link BioStrand Special
      ]])
    elseif ft == "sam" or ft == "vcf" then
      vim.cmd([[
        syntax match BioMeta "^[@#].*$"
        syntax match BioChrom "^\([^@#]\S*\)"
        syntax match BioNumber "\<\d\+\>"
        highlight default link BioMeta Comment
        highlight default link BioChrom Function
        highlight default link BioNumber Number
      ]])
    end
  end,
})

-- Bioinformatics inspection keybindings
local function open_scratch(title, lines)
  vim.cmd("botright new")
  local buf = vim.api.nvim_get_current_buf()
  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].swapfile = false
  vim.api.nvim_buf_set_name(buf, title)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false
end

vim.keymap.set("n", "<leader>ba", function()
  local file = vim.fn.expand("%:p")
  if file == "" then return end
  local out = vim.fn.systemlist({ "column", "-t", "-s", "\t", file })
  open_scratch("Aligned_Columns", out)
end, { desc = "Align tab-separated columns (BED/GFF/SAM/VCF)" })

vim.keymap.set("n", "<leader>bh", function()
  local file = vim.fn.expand("%:p")
  if file == "" then return end
  local out = vim.fn.systemlist("grep -E '^(>|@|#)' " .. vim.fn.shellescape(file) .. " | head -n 100")
  if #out == 0 then out = { "No header lines found." } end
  open_scratch("Bio_Headers", out)
end, { desc = "Preview headers (FASTA/FASTQ/SAM/VCF/GFF)" })

vim.keymap.set("n", "<leader>bc", function()
  local ft = vim.bo.filetype
  local file = vim.fn.expand("%:p")
  if file == "" then return end
  local cmd
  if ft == "fasta" then
    cmd = "grep -c '^>' " .. vim.fn.shellescape(file)
  elseif ft == "fastq" then
    cmd = "echo $(( $(wc -l < " .. vim.fn.shellescape(file) .. ") / 4 ))"
  else
    cmd = "grep -cvE '^(#|@|$)' " .. vim.fn.shellescape(file)
  end
  local count = vim.fn.trim(vim.fn.system(cmd))
  vim.notify(string.format("%s (%s): %s records", vim.fn.expand("%:t"), ft, count), vim.log.levels.INFO)
end, { desc = "Count sequences or genomic records" })

return {
  {
    "R-nvim/R.nvim",
    ft = { "r", "rmd", "quarto" },
    opts = {
      R_app = "R",
      Rout_more_colors = true,
      hl_term = false,
      auto_start = "on startup",
      objbr_auto_start = false,
    },
  },

  {
    "lervag/vimtex",
    ft = { "tex", "plaintex", "bib" },
    init = function()
      vim.g.vimtex_view_method = vim.fn.executable("zathura") == 1 and "zathura" or "general"
      vim.g.vimtex_compiler_method = "latexmk"
    end,
  },
}

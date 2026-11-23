-- Inline image rendering via snacks.image.
-- Requires a terminal speaking the kitty graphics protocol (ghostty/kitty)
-- and the ImageMagick `magick` binary for format conversion.
return {
	"folke/snacks.nvim",
	opts = {
		image = {
			enabled = true,
			doc = {
				-- Render images referenced from markdown/latex/html documents
				enabled = true,
				-- Show them inline at the reference, not only in a float
				inline = true,
				float = true,
				max_width = 80,
				max_height = 40,
			},
			-- Notify when a conversion fails instead of silently rendering nothing
			convert = {
				notify = true,
			},
		},
	},
}

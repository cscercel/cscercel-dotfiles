;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
(setq doom-font (font-spec :family "IoskeleyMonoTerm Nerd Font Mono" :size 15)
      doom-variable-pitch-font (font-spec :family "IosevkaNerdFont" :size 15))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-themes-enable-bold nil
      doom-themes-enable-italic nil)

(setq doom-theme 'rose-pine-moon-dragon)
;; Specify both a dark and light theme, like so and Doom will choose which one
;; to load based on your system light/dark setting:
;;
;;   (setq doom-theme '(doom-one   . doom-one-light))   ; (DARK . LIGHT)
;;
;; If you want more pro-active theme switching based on OS light/dark mode, look
;; up the `auto-dark' package.

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type 'relative)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `with-eval-after-load' block, otherwise Doom's defaults may override your
;; settings. E.g.
;;
;;   (with-eval-after-load 'PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look them up).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.

;; Disable auto-save files
(setq auto-save-default nil)

;; Disable backup files
(setq make-backup-files nil)

;; Disable lock files (.#filename)
(setq create-lockfiles nil)

;; disable bar left of numbers (don't need it)
(set-fringe-mode 0)

;; Quit without prompt
(setq confirm-kill-emacs nil)
(setq confirm-kill-processes nil)

;; Disable weird stuff
(setq doom-modeline-support-imenu nil
      doom-modeline-lsp-icon nil
      show-help-function nil
      mouse-highlight nil)

;; Projectile projects discovery thingy
(setq projectile-project-search-path '("/home/melvin/projects"))

;; disable diagnostics
(after! lsp-mode
  (setq lsp-diagnostics-provider :none
        lsp-enable-symbol-highlighting nil
        lsp-ui-doc-enable nil
        lsp-modeline-diagnostics-enable nil
        lsp-modeline-code-actions-enable nil
        lsp-eldoc-enable-hover nil
        lsp-ui-sideline-enable nil))

;; completion
(setq lsp-completion-enable nil)
(with-eval-after-load 'company
  ;; Automatic popup
  (setq company-idle-delay 0.1)

  ;; Current-buffer words only
  (setq company-backends '(company-dabbrev))

  ;; Navigation
  (define-key company-active-map (kbd "C-n")
              #'company-select-next)
  (define-key company-active-map (kbd "C-p")
              #'company-select-previous)

  ;; Accept with y
  (define-key company-active-map (kbd "C-y")
              #'company-complete-selection)

  ;; Disable TAB completion
  (define-key company-active-map (kbd "TAB") nil)
  (define-key company-active-map (kbd "<tab>") nil))

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482169;
	b=NfKxgbpdOFVIKtUkoLTJVLGgDh5gLhhfdbMCucPMS7FLkAU66HrNSKK0j/2fKJxPtuP/
	 peL1BouZvCp9VgR9KR5UoFSFsReAFPNGv1YZr/x81aPy5qWPVqMHwr7loX8XBCoXurPA8
	 yOl7SM2iB++8DwKbR4OHESGdnrDcw3oCrd+hsfNBj+LubP5ytGksH3h04eLuSfMYsIHjz
	 b6oBJ7PHIsvGl09hoGeyVb7LvFxVpCGKyrRKk8PmmR5tvujjBtRRQGdZbeHTXhKF0cWRU
	 X/aqH3lY+Lx2Wu4PBi4hGAuz8/AciCJonPVYeKeIJW/00K4Tj7Hp4E4JH10Oe2ejm6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482169;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9t2Um6VLcyMlp6bOUyhX98U8doWxjrUJ4vB3iadrd/k=;
	b=BWzBv8so6I9rbPT6DXQuIeryFrrDKypA5D5qw8FAnFN5K846GSEhYRrNYMW4mQazxajX
	 i8whKLt9HEYefUvUjf1PWK+Q9oqAHauHPsWuzJOodqNCkGHWruqhOkg/Zae58N9HLCR27
	 QzGzvhKzbOISarusls9hyaKaLmYQnO+MrmKzFRPpE8WITGGfujSWbiLFd7H3Go2WvsnWb
	 B5ifs/BQYuuYqRYDg706Heh81e8Fh3fci4QiMYboXAkxwiOtl7Csdl1PlS+LM3B7zGfWc
	 k/E12/YAqA/tqWObzC8/NwnCeN7gNwpILgtmqKkJqWuZttAz97gXbAUYOh1i5yv9WUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGYduiPp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230AB606A31F;
	Mon, 28 Dec 2026 18:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGYduiPp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83BA61F000D9;
	Mon, 28 Dec 2026 18:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482168;
	bh=9t2Um6VLcyMlp6bOUyhX98U8doWxjrUJ4vB3iadrd/k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QGYduiPp22IyvR+0uQ3yejt56Qc70EAhq1TAQZ1a0OvhjA5Ei4a4XFhr00WvTitDs
	 lpjFNuGpF9JhFqT7hDfBcIHxdYqfNDJI7EffLmDXyK7eryxbiQW82jwR5mv7NRQ1ed
	 XxaerOm1KI9jNCb+1+q87Sr+/FyBn6MrdA9V/OPSQO4m53NNq3bAQ07gT92E4lC1Kc
	 gFejtI+dYLHFFmQjv7cnCvk9t4KXFC1a2GGNq49Yine+Q9M4fv2+lGIZ5XUQ21Up2h
	 TBfjqKMdEXWMkUEBkgh3SbL713lAgY6XwOS7uKgDC5ttxsjbnWm+3ZwJqLCg+4yfKW
	 ZEZw8WR8iWd1w==
Date: Mon, 28 Dec 2026 10:22:47 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linuxppc-dev@lists.ozlabs.org, stable@vger.kernel.org
Subject: Re: [PATCH] crypto: powerpc/p10-aes-gcm - Avoid TOC-relative loads
 in assembly
Message-ID: <20261228182247.GB2550@sol>
References: <20261227193213.75229-1-ebiggers@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227193213.75229-1-ebiggers@kernel.org>

On Sun, Dec 27, 2026 at 11:32:13AM -0800, Eric Biggers wrote:
> aes-gcm-p10.S loads the vpermxor control vector 'permx' using
> TOC-relative relocations permx@toc@ha and permx@toc@l against r2.  This
> is broken when CONFIG_PPC_KERNEL_PCREL=y:
> 
> - When built as a module, loading aes-gcm-p10-crypto.ko fails with
>   -ENOEXEC because arch/powerpc/kernel/module_64.c omits R_PPC64_TOC16*
>   relocation handling.
> 
> - When built into vmlinux, the linker resolves the relocations, but r2
>   is no longer a TOC pointer.  The kernel poisons r2 with -1 at boot and
>   exception entry, and C code may use it as a caller-saved register.  So
>   an AES-GCM call with cryptlen >= 64 reads from a bogus address,
>   typically causing a kernel page fault or loading garbage data.
> 
> This went unnoticed because CONFIG_PPC_KERNEL_PCREL defaults to n and
> requires CONFIG_POWER10_CPU=y, whereas distro kernels typically target
> POWER8 or POWER9.
> 
> Replace the TOC-relative loads with PC-relative loads using 'bcl 20, 31,
> $+4', preserving LR in gcm_update where SAVE_REGS is not used.  Also
> drop the mismatched SYM_DATA_START_LOCAL(PERMX) / SYM_DATA_END(permx)
> wrappers and rename permx to the local label .Lpermx.
> 
> Tested in QEMU with CONFIG_POWER10_CPU=y and CONFIG_PPC_KERNEL_PCREL=y.
> 
> Fixes: 7aa747edcb26 ("crypto: powerpc/p10-aes-gcm - Re-write AES/GCM stitched implementation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
> 
> This patch is targeting libcrypto-fixes.

Applied to libcrypto-fixes.

Reviews/acks appreciated!

- Eric

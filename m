Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798400036;
	b=UOHu3jkkrKy71BSsa9sy9NelJ/5eLcgqbbZIsyEC0Zu+RBngWLWzlDWoMWmCf/ZXDy5T
	 ZWi14xjROOBICNF3sOcrOoX1ExNrPJVmMjhJwd5nfuAH3PmW2tsY3VW7J/Lj2m7jgelRn
	 MSPMGLybDjcy5V9YWbsWek8Y8XZj28XSLZwnWiKp3jn5krCWjmWOoZ16CciC/Yb8IF+4K
	 lUddv6ajq+eG0l9EawYagTeEGikkcfSur1X5krr6Kun62XasXLbBtREfr1+PrbbMaFGA7
	 Che1z/RrtoAguO+WeHH6t2G5uAkx0JVCytV6EzY0/tLfJ6DYHXgei0W/JLJmQFXq5AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798400036;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TuUtWe8KYycDPVsn3zIFtI6AYT0FMzTRYIxpo3JyFZU=;
	b=q9Q2F3M1IJm1EeBWKdV/LtIi2MgojmKzcsSXPDtaPBP+rJajztKTq/fhElNumsT5t88a
	 N/YqrAVK46ndCwaGf7Z0qggdeOsj9z6byLDaILOQ7WmfJDfiHtxis/gn8/QjbCZ6Qydtr
	 BPzm3hV3gECuViMWR0yNIAJCIGVSr3VrJwhX3M2Bjgm74yttd53npKlexnR0LZr/YNDck
	 MDazaOt6m8tb0Ig/MHrLZNzv4xvzTYjzJC1ndtcE7huUWLeq6Co/y06MPMEvXoJDr+ihi
	 4aLgEyCC/o6MaZvV6Q5vmat8I7rAiL3UMDoQHootbChrsj5Zs1TyuE0gDqq1aLy5X6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrZYN1q1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF75606A31A;
	Sun, 27 Dec 2026 19:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrZYN1q1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26ADC1F000D9;
	Sun, 27 Dec 2026 19:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798400036;
	bh=TuUtWe8KYycDPVsn3zIFtI6AYT0FMzTRYIxpo3JyFZU=;
	h=From:To:Cc:Subject:Date;
	b=WrZYN1q1LSu6mkiNXHV8XgbXCVQ2JgIR20ubCCY+OvKwJZSNkQbVPRxf652eBnTnL
	 alvev4TVHjZi3oTWIM6oIh65FbVtCU6biVqg8B5kIpX+F6bNH0mIvbMTUtLzEHrzki
	 hQFF/T5h5IKv5dgaatxePgZnynHoHIfYNvhc4F///TxfrREJ4OiTv6EnEk06BMdWY0
	 BkNGt4KhDIx0qeUQYaZD1310I4rgZuHPNHoTHwedoAt1v8vGytJCwhgLtFk5mSMOYn
	 4+c7mYCs2UwRGB5Hl8gBLPejTmsTTIeY6s2AnuUrdKxTMdaQB4DCpmO8g3+6sVsrLm
	 HMdjl1kd5ZdcA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linuxppc-dev@lists.ozlabs.org,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] lib/crypto: powerpc/chacha: Avoid TOC-relative loads in assembly
Date: Sun, 27 Dec 2026 11:33:51 -0800
Message-ID: <20261227193351.75442-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

chacha-p10le-8x.S loads the vpermxor control vectors 'permx' using
TOC-relative relocations permx@toc@ha and permx@toc@l against r2.  This
is broken when CONFIG_PPC_KERNEL_PCREL=y:

- When built as a module, loading libchacha.ko fails with -ENOEXEC
  because arch/powerpc/kernel/module_64.c omits R_PPC64_TOC16*
  relocation handling.

- When built into vmlinux, the linker resolves the relocations, but r2
  is no longer a TOC pointer.  The kernel poisons r2 with -1 at boot and
  exception entry, and C code may use it as a caller-saved register.  So
  a ChaCha call with len >= 256 reads from a bogus address, typically
  causing a kernel page fault or loading garbage data.

This went unnoticed because CONFIG_PPC_KERNEL_PCREL defaults to n and
requires CONFIG_POWER10_CPU=y, whereas distro kernels typically target
POWER8 or POWER9.

Replace the TOC-relative loads with PC-relative loads using 'bcl 20, 31,
$+4'.  LR has already been saved by SAVE_REGS at both call sites.  Also
drop the SYM_DATA_START_LOCAL(PERMX) / SYM_DATA_END(PERMX) wrappers and
rename permx to the local label .Lpermx.

Tested in QEMU with CONFIG_POWER10_CPU=y and CONFIG_PPC_KERNEL_PCREL=y.

Fixes: 62d9e4750655 ("crypto: chacha20-p10 - An optimized Chacha20 implementation with 8-way unrolling for ppc64le")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---

This patch is targeting libcrypto-fixes.

 lib/crypto/powerpc/chacha-p10le-8x.S | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/lib/crypto/powerpc/chacha-p10le-8x.S b/lib/crypto/powerpc/chacha-p10le-8x.S
index 7a32fc6493f12..5d30b2e17ba5e 100644
--- a/lib/crypto/powerpc/chacha-p10le-8x.S
+++ b/lib/crypto/powerpc/chacha-p10le-8x.S
@@ -619,8 +619,10 @@ SYM_FUNC_START(chacha_p10le_8x)
 	vspltisw 21, 12
 	vspltisw 23, 7
 
-	addis	11, 2, permx@toc@ha
-	addi	11, 11, permx@toc@l
+	bcl	20, 31, $+4
+1:
+	mflr	11
+	addi	11, 11, .Lpermx - 1b
 	lxvw4x	32+20, 0, 11
 	lxvw4x	32+22, 17, 11
 
@@ -766,8 +768,10 @@ Loop_last:
 
 	vspltisw 21, 12
 	vspltisw 23, 7
-	addis	11, 2, permx@toc@ha
-	addi	11, 11, permx@toc@l
+	bcl	20, 31, $+4
+1:
+	mflr	11
+	addi	11, 11, .Lpermx - 1b
 	lxvw4x	32+20, 0, 11
 	lxvw4x	32+22, 17, 11
 
@@ -832,9 +836,7 @@ Out_no_chacha:
 	blr
 SYM_FUNC_END(chacha_p10le_8x)
 
-SYM_DATA_START_LOCAL(PERMX)
 .align 5
-permx:
+.Lpermx:
 .long 0x22330011, 0x66774455, 0xaabb8899, 0xeeffccdd
 .long 0x11223300, 0x55667744, 0x99aabb88, 0xddeeffcc
-SYM_DATA_END(PERMX)

base-commit: a79bf1f88dfcc4669a7b8c8dd1dcf354deda32bc
-- 
2.98.0


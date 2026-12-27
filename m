Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798400027;
	b=BPDftbh/AjPwYppIpaByhG2iLU4sQmBT5X+MgC6siYZ7xPfCvuCopvKwB35Ldaq4ujpX
	 +yru6nPW4Md9fct4dwF3w9gwnDKoamNTzdGNcL4mEyWE9sjP81tAoTssdzWhak2lWbiw/
	 /xvARmTcwiBU9MWHDMC7q3yx1WKGTzqdb7WMK8I8lKXByeYU4E3Ac4wvOmHubKNg6KZp1
	 Dk+I0Eg5LFyDn9YN4pLL35NF2u0Qioel9GJNHhuwI95cDWImDfpcdNcOyXNUmwyLeN+HY
	 VCt2GEMcZhLAmkHuUPHX3aAHX5vdNPUqEG6cpUnu/Ewtkzf4IIZV1oAYJ1EzuhB735g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798400027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C8pXYYsZ/wdBY1Cxhl56LC1/nxvayMq61tBy7oQZUSI=;
	b=Yf28a0sUAPXEjbMDZ/UduHFgsXgLVJIiI4pbVl97aWHCZcM7nqjCpQP8eWUvvJ6QjnOB
	 NGFoHgqmlqkrM/rlziBoRAjLYT8wW7+uVrduO8j3paVqbyfxlfcnF+Hcq7Umzjk7lp/D8
	 trf+f9/SvPBLyA2XOukhdYnoJsyDSLA6GnHhVtNNu+lUO5753Ah7pQNnJs2XhxGk8UXYm
	 N/qNZGERIJwgU+kJX3Y0M3sZOfT9PwbUgxTY2xHgLQg88zH+LswWJVC5OuodKiqf6cHh8
	 dwus/C9db6wV24tA77l3HTgo6MQWOZGuiHGzKzMFvd9vF7czLTyGMu2fi7IOtUNmRyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpUhGQRC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125F2606A31A;
	Sun, 27 Dec 2026 19:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpUhGQRC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FFDF1F000D9;
	Sun, 27 Dec 2026 19:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798400026;
	bh=C8pXYYsZ/wdBY1Cxhl56LC1/nxvayMq61tBy7oQZUSI=;
	h=From:To:Cc:Subject:Date;
	b=mpUhGQRCdwFVI31vh6dIUb13MppYZEpEOLhrvHVywvZknOBqJmmLHZ3kt/Vv63Sgx
	 LXRDE2fZM/P7O8Xc/yJdDzUAZip/CSsR2vrJdIfhz7HlNRwYkb6HyyOlnOz3dBk1Kw
	 CHcZTB+3YBfW7NeoCvRi+2CnLdOMQmVBI4CtOO5GdaTNOY5lB5Nm5zWSmr+N10yBHa
	 n1QP7iKwKV1RnsHWlWFN7EKaCvDtRBAk1KxTNuj7wSC0vO5UU3bysEWtF2Y7F5IowB
	 UAhWf/oE4voEBpYSWMcuTKaA4JLP21z/DEYkQsBU3yc5gtvf75z2Uf1x+OkfzTGZ+x
	 EUA3gutLIUKAA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linuxppc-dev@lists.ozlabs.org,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: powerpc/p10-aes-gcm - Avoid TOC-relative loads in assembly
Date: Sun, 27 Dec 2026 11:32:13 -0800
Message-ID: <20261227193213.75229-1-ebiggers@kernel.org>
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

aes-gcm-p10.S loads the vpermxor control vector 'permx' using
TOC-relative relocations permx@toc@ha and permx@toc@l against r2.  This
is broken when CONFIG_PPC_KERNEL_PCREL=y:

- When built as a module, loading aes-gcm-p10-crypto.ko fails with
  -ENOEXEC because arch/powerpc/kernel/module_64.c omits R_PPC64_TOC16*
  relocation handling.

- When built into vmlinux, the linker resolves the relocations, but r2
  is no longer a TOC pointer.  The kernel poisons r2 with -1 at boot and
  exception entry, and C code may use it as a caller-saved register.  So
  an AES-GCM call with cryptlen >= 64 reads from a bogus address,
  typically causing a kernel page fault or loading garbage data.

This went unnoticed because CONFIG_PPC_KERNEL_PCREL defaults to n and
requires CONFIG_POWER10_CPU=y, whereas distro kernels typically target
POWER8 or POWER9.

Replace the TOC-relative loads with PC-relative loads using 'bcl 20, 31,
$+4', preserving LR in gcm_update where SAVE_REGS is not used.  Also
drop the mismatched SYM_DATA_START_LOCAL(PERMX) / SYM_DATA_END(permx)
wrappers and rename permx to the local label .Lpermx.

Tested in QEMU with CONFIG_POWER10_CPU=y and CONFIG_PPC_KERNEL_PCREL=y.

Fixes: 7aa747edcb26 ("crypto: powerpc/p10-aes-gcm - Re-write AES/GCM stitched implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---

This patch is targeting libcrypto-fixes.

 arch/powerpc/crypto/aes-gcm-p10.S | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/arch/powerpc/crypto/aes-gcm-p10.S b/arch/powerpc/crypto/aes-gcm-p10.S
index 89f50eef35121..17f0444d0b565 100644
--- a/arch/powerpc/crypto/aes-gcm-p10.S
+++ b/arch/powerpc/crypto/aes-gcm-p10.S
@@ -598,8 +598,12 @@ SYM_FUNC_START(gcm_update)
 	li	10, 80
 	lxvd2x	5+32, 10, 4	# Hh
 
-	addis	11, 2, permx@toc@ha
-	addi	11, 11, permx@toc@l
+	mflr	0
+	bcl	20, 31, $+4
+1:
+	mflr	11
+	mtlr	0
+	addi	11, 11, .Lpermx - 1b
 	lxv	10, 0(11)	# vs10: vpermxor vector
 
 	li	9, 64
@@ -666,8 +670,10 @@ SYM_FUNC_START(aes_p10_gcm_encrypt)
 	vspltisb 22, 1
 	vsldoi	31, 31, 22,1	# counter 1
 
-	addis	11, 2, permx@toc@ha
-	addi	11, 11, permx@toc@l
+	bcl	20, 31, $+4
+1:
+	mflr	11
+	addi	11, 11, .Lpermx - 1b
 	lxv	10, 0(11)	# vs10: vpermxor vector
 	li	11, 0
 
@@ -944,8 +950,10 @@ SYM_FUNC_START(aes_p10_gcm_decrypt)
 	vspltisb 22, 1
 	vsldoi	31, 31, 22,1	# counter 1
 
-	addis	11, 2, permx@toc@ha
-	addi	11, 11, permx@toc@l
+	bcl	20, 31, $+4
+1:
+	mflr	11
+	addi	11, 11, .Lpermx - 1b
 	lxv	10, 0(11)	# vs10: vpermxor vector
 	li	11, 0
 
@@ -1228,9 +1236,7 @@ __Invalid_msg_len:
 	blr
 SYM_FUNC_END(aes_gcm_out)
 
-SYM_DATA_START_LOCAL(PERMX)
 .align 4
 # for vector permute and xor
-permx:
+.Lpermx:
 .long 0x4c5d6e7f, 0x08192a3b, 0xc4d5e6f7, 0x8091a2b3
-SYM_DATA_END(permx)

base-commit: a79bf1f88dfcc4669a7b8c8dd1dcf354deda32bc
-- 
2.98.0


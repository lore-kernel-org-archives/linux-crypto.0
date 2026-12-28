Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496535;
	b=ldboNsgSaMQxm3C5s+yBmL58of9wncR1u2POBil4aL2dZnGXUpvdkvpv+vzip6Xtv0Dx
	 9p7ekC8eMcCaKxxSiE97oVhuJgbNG+74MoAUQaPyw/MgR0c+PnY/e8OTQvacEbixrX5GP
	 A6nXlUKFgflNg2Ptk905H136YIWmw7EcW61Og9iQrveftPTzxbdtY6xw//ABQXW0ZUpjL
	 w3w7URQ2llwL5pTCL81/5JoIUou9jHVPcoG72Pl3rj/X/50MVBLGKNnwGoe7GUKxTTTu3
	 +ZIVLQJfSoyYKpRd3l10KkLGDSUvyD/F7Q7N+I4cCO/0Tcs4UNkOCMmpDaYB2YM5EtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496535;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7/bWEHkTbrQJTLfSHTkxoy4j8JR898SUKjW6qxGEppI=;
	b=4fMa+iTIzwH637R9rpH2qbfrZiqu5G/AAH9c1FkYSlsxQnA/J+lMDLsFf390IYWUp0Fs
	 gGIKEKM0Odq3rHmIPpNhP4xKunNVzAUzWeRkZMorGMZh90fScFygtRVZ9K/AA8vfsuvUH
	 vQSfHXTbexcOYTpr96ndD8VfqwV6e42RZrdWBULBDsBEAZnzJEzAVuagDRmT1qqLfYs46
	 5wK/AB2C+CGCyzIhk49RjhpWUOIF0yCv/1ZuQcjCBTpXCo7BZwzQw0ydUPoVxq1+przMd
	 F4y18gPSLj2OPoB7qVoP4WL5wbNWZCjZpaiRa8b3WQ68IIcCc1peItwfKgZf9JzyOnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1RqD9PT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AF3606A696;
	Mon, 28 Dec 2026 22:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1RqD9PT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78DE41F000DA;
	Mon, 28 Dec 2026 22:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496534;
	bh=7/bWEHkTbrQJTLfSHTkxoy4j8JR898SUKjW6qxGEppI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j1RqD9PTM7DWP1eolJenHKKd4vdMsfpjYykQk5y8sAweAMMSPykXeGrJt4yzjOkDv
	 IhCCp3AT7aT79xE9TcCUjECsrNhn34KIZYE43MJfD69I8Jgj+TZmQaaiewzZeIjoWS
	 mWf5ClX8EhgfXcgcmwMZFBMknO3bvMvCYE8OMTyYgdoNrO/ccdDI+CN1zIEk4w9gYY
	 xxAgp4e94+8aZhug6xRvI79NwqTnpOg8JfD8Dl++u/mXUA67OSTWL0MakKP9ZsIx/H
	 tOvNVblA8Od6xGP1NgznDNZ4mXCDZprFRZj0nP3Qykf3t+QttDJkCOm6m0r2hZ5TVQ
	 TnldDPiUYV9iw==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-s390@vger.kernel.org,
	=?UTF-8?q?Breno=20Leit=C3=A3o?= <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 03/40] crypto: powerpc/p10-aes-gcm - Avoid TOC-relative loads in assembly
Date: Mon, 28 Dec 2026 14:21:06 -0800
Message-ID: <20261228222145.1157409-4-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228222145.1157409-1-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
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
-- 
2.98.0


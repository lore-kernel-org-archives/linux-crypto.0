Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835871;
	b=ZOCM8IdGKRyR8hA8FIGX9UM4e7jTEJcoU7H1e9n93HllcDS9QzGOUFpWmTeMItDUCzxR
	 2oFY9QvFsfKWIlTni6L4vW1KxbkKl6dNUBIet+qFam97ySutAR4Fe38gpp/YaYYPBp40j
	 Y6KnxtPUSPPptH3rBDBrR6zGTfAbIfnwlXEFsmzXdD36kDdAbA47PVEIoEEZFttpTowa4
	 OmgqZ0xvWaDcbVKpqAUrrJIqBZFmKD/J6MmQRmHtIGvYAXggG0eMCCvkEBdtJpN4ob79p
	 mQhMjfL8mSOcqegUHdzKS4+h8y1gOSPlpzvezkiaByUAVHbScyfvPEKKBKHLZNTHeew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0973V4/hn0GZnZyuX7ULHEmCiGRewE1DWuhLWBW/8So=;
	b=f5RhE/Cpz19Oiawrvy8h92RH1hnTjriYNm4yrcPWVoJgkj0z520Q96tYa+2qAkyzMjrP
	 HzNZlPJjnmYK99ZeO6jWiZeXwgMANpbmWy44xGwPIfUVoOMyQA838CmyHauEpX6k0RitT
	 IicOsnt83oQ8rbECwhdd/UGV86zTdMNsMLxS/SeAgKFzrAB/+XxAa2VUXMFP1JZniZZgG
	 6MKwkfcawSQtc8VxV9Z4BlE27jdWtDj1vK82ndbDdfZacBF2BmF0ZTRaZLTIyMLrB702+
	 QbntcGzuXiiZ1iuYqRtB3F6Ag6RMY4gVBo7kMERpW9NRbGy0/oGGHUHcYI6mGpvFwyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NEJjvpXo;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A07606A31D
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 17:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NEJjvpXo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=09
	73V4/hn0GZnZyuX7ULHEmCiGRewE1DWuhLWBW/8So=; b=NEJjvpXoA20TOHHoo3
	i1mEqm+12sEs2/o1yahQRuVAjrIIK1ucozoo9k17Zv1XNliJmrzOBFZxAppVhVvL
	7F5BNrmSYtzT6sEl+N7Nv7an8P7JhDETKDEV6NjYITsEhLz7gRt46RSACSci0m7x
	2qyHHvJKliAqFFbEk4u9IJG7w=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgBXzBsIihlrzdroKA--.55204S2;
	Thu, 10 Dec 2026 01:04:08 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: herbert@gondor.apana.org.au
Cc: Forest Huang <foresthhys@163.com>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Subject: [PATCH] crypto: aes: honor continuation flag for XTS
Date: Thu, 10 Dec 2026 01:04:07 +0800
Message-ID: <20261209170407.632979-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:PSgvCgBXzBsIihlrzdroKA--.55204S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuw1DCF4xtw4kJFWDZFWkJFb_yoW7urykpF
	s8AFWFyF1DJF1rJ34vvryrJa1Svwn3Za1aya1DGryIk3ZYgr4kZryayFy5ZFykJrn5uay2
	vayUt3yUX3WjqFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRAgA7UUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbCzwnFzGsZigkHcQAA3I

AF_ALG marks continuation skcipher requests with
CRYPTO_SKCIPHER_REQ_CONT. The AES-XTS frontend never reads that flag:
both the fast path and nonlinear helper pass a hard-coded false
continuation argument to the XTS library. The second AES block is
therefore encrypted with the initial tweak instead of the tweak advanced
from the previous continuation block.

The PoC tests both MSG_MORE/send-side continuation and
short-read/receive-side continuation. It compares the chunked result
with a one-shot request and independently computes the expected XTS
values through ecb(aes). Only the second 16-byte block differs.

Affected version:
  HEAD: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
  Tree: v7.4-rc5-103-gd06ce6f1eb5e
  Compiler: GCC 14.2.0 (builds performed out of tree)

Impact:
A continuation operation produces a different ciphertext or plaintext
result from a logically equivalent single request. Users relying on
streaming AF_ALG requests receive incorrect cryptographic output.

A local unprivileged user can use xts(aes) through AF_ALG and obtain
incorrect streaming cryptographic output. This is a correctness defect,
not a memory-safety issue or privilege escalation.

Trigger:
Open xts(aes) through AF_ALG, submit a continuation request with
CRYPTO_SKCIPHER_REQ_CONT, and compare the result with the
non-continuation operation.

Send or receive a 32-byte XTS request in two 16-byte continuation steps.
Compare the result with an equivalent one-shot 32-byte request using the
same key and IV.

Reproduction:
Complete reproduction material:
console output: https://gist.githubusercontent.com/ForestHYS/c7303ce0b2700e181c8bcf2acebb6e61/raw/137f403972e69fb99b71c2b64b872af9b7061722/console-output.txt
kernel config:  https://gist.githubusercontent.com/ForestHYS/c7303ce0b2700e181c8bcf2acebb6e61/raw/137f403972e69fb99b71c2b64b872af9b7061722/kernel-config.txt
reproducer:     https://gist.githubusercontent.com/ForestHYS/c7303ce0b2700e181c8bcf2acebb6e61/raw/137f403972e69fb99b71c2b64b872af9b7061722/poc.c

Build and run:
SCRATCH=$PWD/repro
mkdir -p "$SCRATCH/build"
cp kernel-config.txt "$SCRATCH/build/.config"
make -C /data/linux O="$SCRATCH/build" olddefconfig
make -C /data/linux O="$SCRATCH/build" -j"$(nproc)" bzImage

gcc -static -O2 -Wall -Wextra -o xts_cont_oracle poc.c
mkdir -p initramfs/dev initramfs/proc initramfs/sys
cp xts_cont_oracle initramfs/init
(cd initramfs && find . -print0 | cpio --null -o -H newc | gzip -9) \
  > initrd.gz

qemu-system-x86_64 -m 1024 -smp 2 -cpu max -nographic -no-reboot \
  -kernel "$SCRATCH/build/arch/x86/boot/bzImage" -initrd initrd.gz \
  -append "console=ttyS0 rdinit=/init panic=-1"

Observed result:
oneshot_xts=9a161b9b3b40c1caf45b7da52fb2144d9b8fe3f18038ebaa6b3a6e74fcc32974
chunked_xts_msg_more=9a161b9b3b40c1caf45b7da52fb2144d0bdeb0fe10f647dea17878829a3fd6df
chunked_xts_short_recv=9a161b9b3b40c1caf45b7da52fb2144d0bdeb0fe10f647dea17878829a3fd6df
ORACLE root: msg_more_chunk_equals_oneshot=0
ORACLE root: short_recv_chunk_equals_oneshot=0
MODEL chunked_second_is_not_correct_xts=1

Controls:
The PoC validates an AES-128 ECB known-answer vector, computes the
correct and buggy second XTS blocks independently, and checks one-shot
encryption/decryption. The unprivileged setuid(65534) run produces the
same mismatches. Two fresh boots and a preserved patched image provide
the positive and fix-direction controls.

Root cause:
The AES-XTS frontend initializes its continuation argument to false and
never reads CRYPTO_SKCIPHER_REQ_CONT from the request flags, so
streaming requests restart the XTS tweak.

Fix:
Propagate CRYPTO_SKCIPHER_REQ_CONT into all AES-XTS library calls,
including the linear fast path and nonlinear path.

Validation:
The unpatched and patched kernels were both booted and exercised in
QEMU. The patch applies cleanly to current HEAD and is strict-checkpatch
clean.

Fixes: 94efa0c9fb36 ("crypto: aes - Add XTS support using library")
Signed-off-by: Forest Huang <foresthhys@163.com>

---
diff --git a/crypto/aes.c b/crypto/aes.c
index 9508a975d..d6c639a9d 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -549,7 +549,7 @@ static noinline int crypto_aes_xts_crypt_nonlinear(struct skcipher_request *req,
 	u8 tmp[2 * AES_BLOCK_SIZE] __aligned(__alignof__(long));
 	unsigned int main_len = req->cryptlen;
 	unsigned int tail_len = main_len % AES_BLOCK_SIZE;
-	bool cont = false;
+	bool cont = !!(req->base.flags & CRYPTO_SKCIPHER_REQ_CONT);
 
 	if (unlikely(tail_len)) {
 		/*
@@ -583,7 +583,9 @@ static __maybe_unused int crypto_aes_xts_encrypt(struct skcipher_request *req)
 	if (likely(skcipher_request_is_linear_lowmem(req))) {
 		/* Fast path */
 		aes_xts_encrypt(sg_virt(req->dst), sg_virt(req->src),
-				req->cryptlen, req->iv, key, /* cont= */ false);
+				req->cryptlen, req->iv, key,
+				/* cont= */ !!(req->base.flags &
+					       CRYPTO_SKCIPHER_REQ_CONT));
 		return 0;
 	}
 	return crypto_aes_xts_crypt_nonlinear(req, /* enc= */ true);
@@ -599,7 +601,9 @@ static __maybe_unused int crypto_aes_xts_decrypt(struct skcipher_request *req)
 	if (likely(skcipher_request_is_linear_lowmem(req))) {
 		/* Fast path */
 		aes_xts_decrypt(sg_virt(req->dst), sg_virt(req->src),
-				req->cryptlen, req->iv, key, /* cont= */ false);
+				req->cryptlen, req->iv, key,
+				/* cont= */ !!(req->base.flags &
+					       CRYPTO_SKCIPHER_REQ_CONT));
 		return 0;
 	}
 	return crypto_aes_xts_crypt_nonlinear(req, /* enc= */ false);


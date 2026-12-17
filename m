Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551527;
	b=B7dBQDltBrxFyk9105HLuSD1lupe1ZLZGvyizqnxCCbNUy/4lvziH/5gTej9A5MSJOcQ
	 85F/GLqwNG3a2hj4tswMZMRDVfULO/3OXreMiTbGbLUSf81hz41wi+lohEGC+SSsg5x/H
	 zjy23zIz70IYFdoeJRrp++5ElLgt0NNTFfNpWHjTtSFH1+xW6ECTaeMuEDxsofBd9uXIc
	 FN/92rl/reRM6/R1RVOqLIjLQNeoaqe91/FSBXPosQlFduvsV90bK4Tm/vDmSOdE10cNY
	 w/C9jhANfB1PfOKewgfkeLts+PZbb1cykjGZu4quXQq4Mqocdy1iMLWlqwVP4Uayjfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lSizxDqxGLW6s9xenrB1H7Ucnr5GT9bOB0uJ4ECL0Uk=;
	b=am3LZi5gpFN5WAM3SvrxitoWRiUpTFcI4Ro8iocMDBAtkO59w9qPfLEIdiwX+l1Oba+0
	 4JsyBLjF4U5bKC6RiQ7eH5xHoXMLh7KKCnCJqyFQOpVYQBUO24oWhExhDz5mEmVBj/E/U
	 /ZkhGcQ1yPw/upvc76FBPcHkS07XBTp8/6R6bHbuUSxpj9gOFhzsHMxbQkcb4qmn47jUR
	 FtjQUA57XUdMsD0rYKAeceow3xKPgRbwHJ39mES2qyA5Nnt/omwiB1X4EvphrsiuRDJTH
	 z9QTzXRkjZFXLbBjLxH2mRzeXPV5liDoPB6V/1M1DEgeWSj3R89XmBcS69Hs1DVBdNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJ1OQ3cs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E5275606A31D;
	Thu, 17 Dec 2026 23:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJ1OQ3cs
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D25F61F000D9;
	Thu, 17 Dec 2026 23:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551526;
	bh=lSizxDqxGLW6s9xenrB1H7Ucnr5GT9bOB0uJ4ECL0Uk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QJ1OQ3cshl66Iqo4U2IZQr6pT4/KHCINv/kI33m/p6HJ4KpRLqDYPVjgarZyzlOLR
	 1qxADgvL0wprxiOxQ9S3E/kU8uM1OEay1To9xeWdrglccrf51nYZofPc0Qd7yHVGGf
	 Qt3+xi+3p2r1ea0k070DXEyo9pRaP2lp3RNoLrPQl0FTgc2jS4ZQ2amGq2Wdvj8tVs
	 JCh7tEFfosgqcCyn1RA1gGLppr2AyIKjw8k2orNVCp20ymENHG9sCROmAaCiM9pjEO
	 249Rp4opySqnBGZcsjDMvrrKVud0Sj7Qz0En0t1QaE9CS2CHCfG+xtJGf66ZC2Hdr6
	 /pGMbGD4m5V9Q==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v5 13/38] KEYS: trusted: Allow TPM2 blobauth up to the largest name digest
Date: Fri, 18 Dec 2026 01:50:41 +0200
Message-ID: <20261217235106.2732079-14-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217235106.2732079-1-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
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

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

A 32-byte SHA-256 authorization fails with -EINVAL because the TPM 1.2
buffer holds only 20 bytes. Size the TPM 2.0 blobauth and HMAC buffers
for the largest supported digest. Check the selected Name algorithm's
limit before TPM2_Create.

Keep the 40-character hex encoding and TPM 1.2 limit unchanged.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-sessions.c          |  8 +++-----
 include/keys/trusted_tpm.h                |  3 ++-
 security/keys/trusted-keys/trusted_tpm1.c | 14 +++++---------
 security/keys/trusted-keys/trusted_tpm2.c |  3 ++-
 4 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 38f5c55b5f96..6c6a8a4ad77c 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -74,17 +74,15 @@ struct tpm2_auth {
 	u8 our_nonce[SHA256_DIGEST_SIZE];
 	u8 tpm_nonce[SHA256_DIGEST_SIZE];
 	/*
-	 * the session key and passphrase are the same size as the
-	 * name digest (sha256 again).  The session key is constant
-	 * for the use of the session and the passphrase can change
-	 * with every invocation.
+	 * The session key uses SHA-256. The passphrase can be as long
+	 * as the name digest of the object being authorized.
 	 *
 	 * Note: these fields must be adjacent and in this order
 	 * because several HMAC/KDF schemes use the combination of the
 	 * session_key and passphrase.
 	 */
 	u8 session_key[SHA256_DIGEST_SIZE];
-	u8 passphrase[SHA256_DIGEST_SIZE];
+	u8 passphrase[TPM2_MAX_DIGEST_SIZE];
 	int passphrase_len;
 	/* saved session attributes: */
 	u8 attrs;
diff --git a/include/keys/trusted_tpm.h b/include/keys/trusted_tpm.h
index 9a83269821e5..e099cec33afb 100644
--- a/include/keys/trusted_tpm.h
+++ b/include/keys/trusted_tpm.h
@@ -1,4 +1,5 @@
 /* SPDX-License-Identifier: GPL-2.0 */
+
 #ifndef __TRUSTED_TPM_H
 #define __TRUSTED_TPM_H
 
@@ -10,7 +11,7 @@ struct trusted_key_tpm {
 	u32 keyhandle;
 	unsigned char keyauth[TPM_DIGEST_SIZE];
 	u32 blobauth_len;
-	unsigned char blobauth[TPM_DIGEST_SIZE];
+	unsigned char blobauth[TPM2_MAX_DIGEST_SIZE];
 	u32 pcrinfo_len;
 	unsigned char pcrinfo[MAX_PCRINFO_SIZE];
 	int pcrlock;
diff --git a/security/keys/trusted-keys/trusted_tpm1.c b/security/keys/trusted-keys/trusted_tpm1.c
index a8dbe2cc77fd..a757231f4d28 100644
--- a/security/keys/trusted-keys/trusted_tpm1.c
+++ b/security/keys/trusted-keys/trusted_tpm1.c
@@ -757,16 +757,12 @@ static int getoptions(char *c, struct trusted_key_payload *pay,
 				break;
 			}
 
-			if (is_tpm2 &&
-			    private->blobauth_len <=
-			    sizeof(private->blobauth)) {
-				memcpy(private->blobauth, args[0].from,
-				       private->blobauth_len);
-				break;
-			}
-
-			return -EINVAL;
+			if (!is_tpm2 ||
+			    private->blobauth_len > sizeof(private->blobauth))
+				return -EINVAL;
 
+			memcpy(private->blobauth, args[0].from,
+			       private->blobauth_len);
 			break;
 
 		case Opt_migratable:
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index edd10ea9052a..e4b706bfe36f 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -226,7 +226,8 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	if (hash < 0)
 		return hash;
 
-	if (!private->keyhandle)
+	if (!private->keyhandle ||
+	    private->blobauth_len > hash_digest_size[private->hash])
 		return -EINVAL;
 
 	rc = tpm_try_get_ops(chip);
-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551564;
	b=0nMTwRhUomuj/LXCiYbl/vO9lDXsUSkkEOvr1DBNFCzByT571OD6pywykeqLYRu61hYV
	 48Mv6PGSWtH0xl1d9pB39m9LGS0dLegUny/wnl+jSkUJ4g9s2iEea8QnJYZB4ja+mnlvC
	 1aAbs52TcdDBShXZdXakoTEY1DeTbu6d/6DA1f+XCuAcyZZQFvd6c2EXSYKKXFPPHTwo9
	 /AktthirPwtR5mLE/rkZDjV28d7VDmsZcn/J+cwce1wdG+YRoyCnacsEE07YlBWzSkVOS
	 FWjNHuCh+W5eUvjflZyc2c66MTI1dg3+dY+4eDZJz754XwNypaDuEMaBwIY+s+Eipxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551564;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oSzzkT2e9cC40G630gNmRB8tCFV/ITKTGJppqK5Ph1U=;
	b=WE29x/XKcdnZ11wh0Wzj6QVGy2d+x3Om5jAhLCoXNo2wYzNjwoNyxQq74nWnbREJ5BTa
	 AMnclguXmBwjl+jTIn1evtTMCrS082W35fm1u6TZBm/MfhVD/VtCi+ZwN6MFdt9ucJTl7
	 /uV4jVoZFj7qangrVKRoGdx05afwiLvfJLjwPeDysZPEY887p4sblR0jps//xASXCQn69
	 q7/UTdtpXcedgDT/fH/TwLjTvtcbb8q8CxfTRMQH12FvUFUaZZv0hsSZQX8E6oDJVuH0k
	 FTAtpQzcoRd5ER8/gHWwP+R9c5vdEyUK49LTk9oTCKLMpBOqumH6V4nKo/K2xfiBLfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXtGx5uz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CB856606A333;
	Thu, 17 Dec 2026 23:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXtGx5uz
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AF0FB1F000DC;
	Thu, 17 Dec 2026 23:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551564;
	bh=oSzzkT2e9cC40G630gNmRB8tCFV/ITKTGJppqK5Ph1U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GXtGx5uz7dG1nLOHjvmkp/oX9Fox4cCGwWdLYASLGAVxr1LBZPxBUkJbU6fn8Vgxn
	 oVW55iDZdMyqReYcrR588NWxlZ6UtJDmAGkaj/nhdUj/hfmD8gvKeNs88OEUkV95RW
	 3kt3OdYkVW/yGo/s5K1buMDGZOW8Sli4RBr5bSYeDzauq+0IH+j3wQzZrqoKG4tjtR
	 VKdoYa9r7wKaEf1Gm9twjrE9cPV55ampdbJqPknWhvxNxx3PeEm+oucP2jub/w5RXm
	 t1B1MyS7q+UkJiJGcyFDWq6IEl0bUcxFgQd92Pp931lFsYzofDwrfZYGuZRQM+4GiN
	 fOmOWAQThCCAg==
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
Subject: [PATCH v5 23/38] tpm2-sessions: Handle partial output blocks in tpm2_kdfa()
Date: Fri, 18 Dec 2026 01:50:51 +0200
Message-ID: <20261217235106.2732079-24-jarkko@kernel.org>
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

From: James Bottomley <James.Bottomley@HansenPartnership.com>

AES-CFB needs 32 bytes of key and IV material even when the session
hash produces 20, 48 or 64 bytes. Writing full digests to the output
only works when its length is a multiple of the digest size.

Use the session hash in tpm2_kdfa() and derive one block at a time as in
TpmHash::kdfa_into(). Copy only the remaining bytes of the last block
and erase the temporary buffer. Keep SHA-256 as the session hash for
now.

Link: https://lore.kernel.org/r/405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com
Link: https://github.com/puavo-org/tpm2-library/tree/main/crates/crypto
Signed-off-by: James Bottomley <James.Bottomley@HansenPartnership.com>
Co-developed-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/Kconfig         |  2 +-
 drivers/char/tpm/tpm2-sessions.c | 76 ++++++++++++++++----------------
 2 files changed, 40 insertions(+), 38 deletions(-)

diff --git a/drivers/char/tpm/Kconfig b/drivers/char/tpm/Kconfig
index 79ca36a19c18..66e7910edd55 100644
--- a/drivers/char/tpm/Kconfig
+++ b/drivers/char/tpm/Kconfig
@@ -9,8 +9,8 @@ menuconfig TCG_TPM
 	imply SECURITYFS
 	select CRYPTO
 	select CRYPTO_HASH_INFO
-	select CRYPTO_LIB_SHA256
 	select CRYPTO_LIB_UTILS
+	select TCG_HASH
 	help
 	  If you have a TPM security chip in your system, which
 	  implements the Trusted Computing Group's specification,
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 74c3b8fcadae..e36d830bc0cb 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -35,10 +35,10 @@
 #include "tpm.h"
 #include <linux/random.h>
 #include <linux/scatterlist.h>
+#include <linux/tcg_hash.h>
 #include <linux/unaligned.h>
 #include <crypto/kpp.h>
 #include <crypto/ecdh.h>
-#include <crypto/sha2.h>
 #include <crypto/utils.h>
 
 /* maximum number of names the TPM must remember for authorization */
@@ -66,6 +66,8 @@ struct tpm2_auth {
 	 * must be less than or equal to 5.
 	 */
 	u32 session;
+	u16 hash_alg;
+	u16 digest_size;
 	/*
 	 * the size here is variable and set by the size of our_nonce
 	 * which must be between 16 and the name hash length. we set
@@ -262,32 +264,33 @@ EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
 
 #ifdef CONFIG_TCG_TPM2_HMAC
 
-/*
- * assume hash sha256 and nonces u, v of size SHA256_DIGEST_SIZE but
- * otherwise standard tpm2_KDFa.  Note output is in bytes not bits.
- */
-static void tpm2_KDFa(u8 *key, u32 key_len, const char *label, u8 *u,
-		      u8 *v, u32 bytes, u8 *out)
+/* Both contexts are session nonces. The requested length is in bytes. */
+static void tpm2_kdfa(const struct tpm2_auth *auth, const u8 *key, u32 key_len,
+		      const char *label, const u8 *u, const u8 *v,
+		      u32 bytes, u8 *out)
 {
-	u32 counter = 1;
 	const __be32 bits = cpu_to_be32(bytes * 8);
-
-	while (bytes > 0) {
-		struct hmac_sha256_ctx hctx;
-		__be32 c = cpu_to_be32(counter);
-
-		hmac_sha256_init_usingrawkey(&hctx, key, key_len);
-		hmac_sha256_update(&hctx, (u8 *)&c, sizeof(c));
-		hmac_sha256_update(&hctx, label, strlen(label) + 1);
-		hmac_sha256_update(&hctx, u, SHA256_DIGEST_SIZE);
-		hmac_sha256_update(&hctx, v, SHA256_DIGEST_SIZE);
-		hmac_sha256_update(&hctx, (u8 *)&bits, sizeof(bits));
-		hmac_sha256_final(&hctx, out);
-
-		bytes -= SHA256_DIGEST_SIZE;
-		counter++;
-		out += SHA256_DIGEST_SIZE;
-	}
+	const size_t label_len = strlen(label) + 1;
+	u8 block[TPM2_MAX_DIGEST_SIZE];
+	u32 counter = 1, offset = 0;
+	u16 alg = auth->hash_alg;
+
+	while (offset < bytes) {
+		u32 len = min_t(u32, bytes - offset, auth->digest_size);
+		__be32 c = cpu_to_be32(counter++);
+		union tcg_hmac_ctx hctx;
+
+		tcg_hmac_init(alg, &hctx, key, key_len);
+		tcg_hmac_update(alg, &hctx, &c, sizeof(c));
+		tcg_hmac_update(alg, &hctx, label, label_len);
+		tcg_hmac_update(alg, &hctx, u, auth->digest_size);
+		tcg_hmac_update(alg, &hctx, v, auth->digest_size);
+		tcg_hmac_update(alg, &hctx, &bits, sizeof(bits));
+		tcg_hmac_final(alg, &hctx, block);
+		memcpy(out + offset, block, len);
+		offset += len;
+	}
+	memzero_explicit(block, sizeof(block));
 }
 
 /*
@@ -545,10 +548,9 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 		u16 len;
 
 		/* need key and IV */
-		tpm2_KDFa(auth->session_key, SHA256_DIGEST_SIZE
-			  + auth->passphrase_len, "CFB", auth->our_nonce,
-			  auth->tpm_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
-			  auth->scratch);
+		tpm2_kdfa(auth, auth->session_key, SHA256_DIGEST_SIZE + auth->passphrase_len,
+			  "CFB", auth->our_nonce, auth->tpm_nonce,
+			  AES_KEY_BYTES + AES_BLOCK_SIZE, auth->scratch);
 
 		if (!tpm_buf_read_u16(buf, &offset_p, &len)) {
 			ret = -EIO;
@@ -693,10 +695,9 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 #ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->attrs & TPM2_SA_ENCRYPT) {
 		/* need key and IV */
-		tpm2_KDFa(auth->session_key, SHA256_DIGEST_SIZE
-			  + auth->passphrase_len, "CFB", auth->tpm_nonce,
-			  auth->our_nonce, AES_KEY_BYTES + AES_BLOCK_SIZE,
-			  auth->scratch);
+		tpm2_kdfa(auth, auth->session_key, SHA256_DIGEST_SIZE + auth->passphrase_len,
+			  "CFB", auth->tpm_nonce, auth->our_nonce,
+			  AES_KEY_BYTES + AES_BLOCK_SIZE, auth->scratch);
 
 		if (parm_len < sizeof(len) ||
 		    !tpm_buf_read_u16(buf, &offset_p, &len) ||
@@ -784,9 +785,8 @@ static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
 		return -EINVAL;
 	memcpy(auth->tpm_nonce, &buf->data[offset], sizeof(auth->tpm_nonce));
 	/* now compute the session key from the nonces */
-	tpm2_KDFa(auth->salt, sizeof(auth->salt), "ATH", auth->tpm_nonce,
-		  auth->our_nonce, sizeof(auth->session_key),
-		  auth->session_key);
+	tpm2_kdfa(auth, auth->salt, sizeof(auth->salt), "ATH",
+		  auth->tpm_nonce, auth->our_nonce, sizeof(auth->session_key), auth->session_key);
 
 	return 0;
 }
@@ -862,6 +862,8 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	}
 
 	auth->session = TPM_HEADER_SIZE;
+	auth->hash_alg = TCG_ALG_SHA256;
+	auth->digest_size = SHA256_DIGEST_SIZE;
 	auth->salted = true;
 
 	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
@@ -892,7 +894,7 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	/* symmetric algorithm mode (must be CFB) */
 	tpm_buf_append_u16(buf, TCG_ALG_CFB);
 	/* hash algorithm for session */
-	tpm_buf_append_u16(buf, TCG_ALG_SHA256);
+	tpm_buf_append_u16(buf, auth->hash_alg);
 
 	rc = tpm_ret_to_err(tpm_transmit_cmd(chip, 0, "TPM2_StartAuthSession"));
 	if (!rc)
-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466178;
	b=1tgNrMGSzrXQCEcr0KL8XuQ5wFNurmIGKvpgRA3O52lcI1aubTQHCzCeHLNaANk4AwR5
	 E0dtfnD1URbFkugJ+2DMmCAQNPPzJsbSBO9WnN0d0WyjO6OWVKHRBtL6pfVhKstChPnw/
	 JGmfRN1SZQfRNca0e2J3DnFjYeYEzWBzGSaRaC3oYroeTCT272SsSKREscNZlPDHAKnoz
	 CRiB3k78LJeyeEUEukBZGygsJ9S7LwYqRj8XjGcAip6UU9vj0njBgfZSriefd0OyD10ne
	 WuPTtK8gURWlooGjckLtSASLzdsF7uqSh/mw/HaKzPaFMCOBcBM9SkLPA2Fj122El7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466178;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fZ/yzVWj2AvBbPFhDMi+1bjc5Ttl70KJ014sgMduwSI=;
	b=TJIszuE4Ylb0JgBRZBsW6VVpa3M1+cXC3Lbm53kJNEgE8QEqohZlFwD8o3voAoEpjw+m
	 /Jco5373W/NDu1CQbODpL71b9IGnBhupPG7AIIusZa56/Wfe6pPBLtrsrMsblBM+n2hkM
	 KvL416ZNUT0UOaJYKbY8j5iInesE2tNs9k33tBlB9WH6GTBmDtRlz7ymnDCYJq7EwUU9G
	 PfAnm/tFLzBMeeWaDZquhOt/HECeTMWJPBoXhxKa1sW/MfiygpB1l0RTECIngsH/YK3em
	 2th8tgBZUKUzuJeiEBQE0aXMVyhWJq9fadVj1iZbOHqynne0LbUzSZuBCiV+MohqOCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMJbgQ+Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DD9A860A260B;
	Thu, 17 Dec 2026 00:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMJbgQ+Y
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CC8541F01564;
	Thu, 17 Dec 2026 00:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466178;
	bh=fZ/yzVWj2AvBbPFhDMi+1bjc5Ttl70KJ014sgMduwSI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LMJbgQ+YvFszSZK5bFKfMqnral6ABN3pGLBipIZnO4jLOqclC1KDt3OaG8jw0SXkH
	 qK3TBUMm7D5/ZjoCC1GKOGNvIlCrS36+tSe3Ig/T238bmKIcSpZ4jEQj8gkQU1PfHA
	 M9HqLjTB0yCQKHej2iR0y+rBBrzAnSEPmhLBBn/glceONHHlH5c04DZm/haBP7abe8
	 QwO8RZ1+bpRxnXcKuFQc4Qu45HzbZvYIZdCsZ07P2dU3mDAsTifNZcMuygh/UJTY5Z
	 pEcz7qwp8S3Rqx15ICasdEi/yViLPf81j96x2a8EP1JVwdbbb8zF/QlPrVqPXwZjFj
	 0LAAzpRVb3kaQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jarkko Sakkinen <jarkko@kernel.org>,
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
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v4 23/37] tpm2-sessions: Handle partial output blocks in tpm2_kdfa()
Date: Thu, 17 Dec 2026 02:07:48 +0200
Message-ID: <20261217000802.3450604-24-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217000802.3450604-1-jarkko@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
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
 drivers/char/tpm/tpm2-sessions.c | 73 ++++++++++++++++----------------
 2 files changed, 38 insertions(+), 37 deletions(-)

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
index dfdfb12859ff..cc1b92dd6f9a 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -54,10 +54,10 @@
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
@@ -85,6 +85,8 @@ struct tpm2_auth {
 	 * must be less than or equal to 5.
 	 */
 	u32 session;
+	u16 hash_alg;
+	u16 digest_size;
 	/*
 	 * the size here is variable and set by the size of our_nonce
 	 * which must be between 16 and the name hash length. we set
@@ -288,32 +290,32 @@ EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
 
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
+		tcg_hmac_update(alg, &hctx, label, strlen(label) + 1);
+		tcg_hmac_update(alg, &hctx, u, auth->digest_size);
+		tcg_hmac_update(alg, &hctx, v, auth->digest_size);
+		tcg_hmac_update(alg, &hctx, &bits, sizeof(bits));
+		tcg_hmac_final(alg, &hctx, block);
+		memcpy(out + offset, block, len);
+		offset += len;
 	}
+	memzero_explicit(block, sizeof(block));
 }
 
 /*
@@ -571,10 +573,9 @@ static int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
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
@@ -718,10 +719,9 @@ static int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *bu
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
@@ -869,9 +869,8 @@ static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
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
@@ -947,6 +946,8 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	}
 
 	auth->session = TPM_HEADER_SIZE;
+	auth->hash_alg = TCG_ALG_SHA256;
+	auth->digest_size = SHA256_DIGEST_SIZE;
 	auth->salted = true;
 
 	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
@@ -977,7 +978,7 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	/* symmetric algorithm mode (must be CFB) */
 	tpm_buf_append_u16(buf, TCG_ALG_CFB);
 	/* hash algorithm for session */
-	tpm_buf_append_u16(buf, TCG_ALG_SHA256);
+	tpm_buf_append_u16(buf, auth->hash_alg);
 
 	rc = tpm_ret_to_err(tpm_transmit_cmd(chip, 0, "TPM2_StartAuthSession"));
 	if (!rc)
-- 
2.47.3


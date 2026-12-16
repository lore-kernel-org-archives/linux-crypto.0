Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454920;
	b=AvuSvepHXHBDkiS+CzHojHxAZxndMupFsqz9gNxfsr5oiCeXZnJuhHUKI0eoP/Z296Lt
	 3NammLTdd+G/NKye+Wta1J0dnG5zrJ+Ssd6TxJWPGn5IyYOy9jwi+LMKOsQvPKusDVxEV
	 uGXfbuHjZwtjCFuDmlXkPuV2Ab64pRE7srIyFswsKgCBY92Ocenrfz1Dc1e2rooDyO0VU
	 aRmBiXHCZ1p1OH/EtmRgQxV9CaeyczHsmyJEeUQK8jfblfycrvZKsdIxcicqSwUYSrCF9
	 nWeiaAvNSH4XxHaWu6+DrwysY4fdjv4LI4M1Ne3mLuB2bB+lbaxVC8QFyTT6G39YOuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454920;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WcLzagT2JdFZ1VgsDyOEYUhYegDUdR7tnfZhLGi0fjU=;
	b=UmuZb6QDDXB2EEzs/IYCOiLcJqzUnrDCqJQ/EfIEfsqEtF8W1WORGIGMoVUkPTzCJzKN
	 OtVjydHPeNiQrWsIw/zIuoBXEq56V/EWLSXCtDg6e7VvYtFpvHjMX+6Beok+RoL1VhbrH
	 DFnQfst1Pqgxtz40QZ1OUrny7gxzRGpE2/nkGvtacSey7+TyaMIPd+Eli2Yt+n5/15G5n
	 kWDoguclhz4oCzR+iNSYs2oVO85ntRFGTQK9ilKDNVUis/CsZ/ka6gj3v1FYa5+jwIi9z
	 23MBYi3DfI2Vv2LXpb3YvCpIhMFhG91bfwzD7gungMG9eGP/OZzL8HMAZPX+m50FyxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPKrgGlc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EF5DE606BFE2;
	Wed, 16 Dec 2026 21:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPKrgGlc
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F0B831F00936;
	Wed, 16 Dec 2026 21:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454919;
	bh=WcLzagT2JdFZ1VgsDyOEYUhYegDUdR7tnfZhLGi0fjU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TPKrgGlcsBNTCfFygBhC1zy9z2e+6fPHA4pMEedkkcwwbbHhq+vI1QlBsCKvnEJoV
	 JwHjg9uZLzY6JKKSNYXHcgEBh9ns4+mZJgoZva/V2lQR7jX7lJZL9RXeDLo8vwAXRl
	 nFAiOgUSVpewKB2xLZjGtKGi6u+IzWDiCxoWaye3xxrJchmgGuWoexqVyGab5rZWVX
	 +xoQufyals88jsN/u3qDLupSNRl5WhDTD7mTbpChthMpQT5wzIlkWjx7d2WNJ4Y/xM
	 m1nG7Ftb4HP2Kmpv7XhX1AFIQWeNYJUNUT6wHVmjlvhTGHUxi+OrFWlu/8xQxr+9hm
	 37w0CvTdsB0zg==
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
Subject: [PATCH v3 10/37] tpm2-sessions: Decouple session HMACs from bus encryption
Date: Wed, 16 Dec 2026 23:00:44 +0200
Message-ID: <20261216210111.2704474-11-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216210111.2704474-1-jarkko@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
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

PolicyAuthValue requires HMAC authorization even on systems without
TPM bus protection. Build the name lookup and HMAC code independently
of CONFIG_TCG_TPM2_HMAC. Guard the salt, scratch buffer and AES key
schedule with the same option as the code that uses them.

Use the session key only for salted sessions. Unsalted sessions use
the object authorization value alone.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/Kconfig         |  4 +--
 drivers/char/tpm/tpm-chip.c      |  2 --
 drivers/char/tpm/tpm2-cmd.c      |  2 --
 drivers/char/tpm/tpm2-sessions.c | 45 +++++++++++++++++---------------
 include/linux/tpm.h              | 33 ++++-------------------
 5 files changed, 31 insertions(+), 55 deletions(-)

diff --git a/drivers/char/tpm/Kconfig b/drivers/char/tpm/Kconfig
index 35aff3003a32..79ca36a19c18 100644
--- a/drivers/char/tpm/Kconfig
+++ b/drivers/char/tpm/Kconfig
@@ -9,6 +9,8 @@ menuconfig TCG_TPM
 	imply SECURITYFS
 	select CRYPTO
 	select CRYPTO_HASH_INFO
+	select CRYPTO_LIB_SHA256
+	select CRYPTO_LIB_UTILS
 	help
 	  If you have a TPM security chip in your system, which
 	  implements the Trusted Computing Group's specification,
@@ -32,8 +34,6 @@ config TCG_TPM2_HMAC
 	default n
 	select CRYPTO_ECDH
 	select CRYPTO_LIB_AESCFB
-	select CRYPTO_LIB_SHA256
-	select CRYPTO_LIB_UTILS
 	help
 	  Setting this causes us to deploy a scheme which uses request
 	  and response HMACs in addition to encryption for
diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 4b3e83e63fdb..10da8df4c68a 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -224,9 +224,7 @@ static void tpm_dev_release(struct device *dev)
 
 	kfree(chip->work_space.context_buf);
 	kfree(chip->work_space.session_buf);
-#ifdef CONFIG_TCG_TPM2_HMAC
 	kfree_sensitive(chip->auth);
-#endif
 	kfree(chip);
 }
 
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index b14e4afc2701..40a93a11ca6e 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -709,7 +709,6 @@ int tpm2_find_cc(struct tpm_chip *chip, u32 cc)
 	return -1;
 }
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 /*
  * Name Size based on TPM algorithm (assumes no hash bigger than 255)
  */
@@ -787,4 +786,3 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 	return name_size_alg;
 }
 EXPORT_SYMBOL_GPL(tpm2_read_public);
-#endif /* CONFIG_TCG_TPM2_HMAC */
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 20b27653c28e..c82c6ef52ae7 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -104,6 +104,7 @@ struct tpm2_auth {
 	 */
 	u8 our_nonce[SHA256_DIGEST_SIZE];
 	u8 tpm_nonce[SHA256_DIGEST_SIZE];
+#ifdef CONFIG_TCG_TPM2_HMAC
 	/*
 	 * the salt is only used across the session command/response
 	 * after that it can be used as a scratch area
@@ -113,6 +114,8 @@ struct tpm2_auth {
 		/* scratch for key + IV */
 		u8 scratch[AES_KEY_BYTES + AES_BLOCK_SIZE];
 	};
+	struct aes_enckey aes_key;
+#endif
 	/*
 	 * the session key and passphrase are the same size as the
 	 * name digest (sha256 again).  The session key is constant
@@ -126,10 +129,10 @@ struct tpm2_auth {
 	u8 session_key[SHA256_DIGEST_SIZE];
 	u8 passphrase[SHA256_DIGEST_SIZE];
 	int passphrase_len;
-	struct aes_enckey aes_key;
 	/* saved session attributes: */
 	u8 attrs;
 	__be32 ordinal;
+	bool salted;
 
 	/*
 	 * memory for three authorization handles.  We know them by
@@ -159,18 +162,15 @@ struct tpm2_auth {
 int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
 			u32 handle, u8 *name, u16 name_size)
 {
-#ifdef CONFIG_TCG_TPM2_HMAC
 	struct tpm2_auth *auth;
 	int slot;
 	int ret;
-#endif
 
 	if (!tpm2_chip_auth(chip)) {
 		tpm_buf_append_handle(buf, handle);
 		return 0;
 	}
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 	slot = (tpm_buf_length(buf) - TPM_HEADER_SIZE) / 4;
 	if (slot >= AUTH_MAX_NAMES) {
 		dev_err(&chip->dev, "too many handles\n");
@@ -192,14 +192,11 @@ int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
 	auth->session += 4;
 	memcpy(auth->name[slot], name, name_size);
 	auth->name_size_tbl[slot] = name_size;
-#endif
 	return 0;
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 err:
 	tpm2_end_auth_session(chip);
 	return ret;
-#endif
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_name);
 
@@ -258,18 +255,15 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 				 u8 attributes, u8 *passphrase,
 				 int passphrase_len)
 {
-#ifdef CONFIG_TCG_TPM2_HMAC
 	u8 nonce[SHA256_DIGEST_SIZE];
 	struct tpm2_auth *auth;
 	u32 len;
-#endif
 
 	if (!tpm2_chip_auth(chip)) {
 		tpm_buf_append_auth(chip, buf, passphrase, passphrase_len);
 		return;
 	}
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 	/* The first write to /dev/tpm{rm0} will flush the session. */
 	attributes |= TPM2_SA_CONTINUE_SESSION;
 
@@ -312,7 +306,6 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 	/* and put a placeholder for the hmac */
 	tpm_buf_append_u16(buf, SHA256_DIGEST_SIZE);
 	tpm_buf_append(buf, nonce, SHA256_DIGEST_SIZE);
-#endif
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
 
@@ -475,6 +468,16 @@ static int tpm_buf_append_salt(struct tpm_buf *buf, struct tpm_chip *chip,
 	crypto_free_kpp(kpp);
 	return rc;
 }
+#endif /* CONFIG_TCG_TPM2_HMAC */
+
+static void tpm2_auth_hmac_init(struct hmac_sha256_ctx *hctx, const struct tpm2_auth *auth)
+{
+	if (auth->salted)
+		hmac_sha256_init_usingrawkey(hctx, auth->session_key,
+					     sizeof(auth->session_key) + auth->passphrase_len);
+	else
+		hmac_sha256_init_usingrawkey(hctx, auth->passphrase, auth->passphrase_len);
+}
 
 /**
  * tpm_buf_fill_hmac_session() - finalize the session HMAC
@@ -506,10 +509,8 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	struct hmac_sha256_ctx hctx;
 	int ret;
 
-	if (!auth) {
-		ret = -EIO;
-		goto err;
-	}
+	if (!auth)
+		return IS_ENABLED(CONFIG_TCG_TPM2_HMAC) ? -EIO : 0;
 
 	/* save the command code in BE format */
 	auth->ordinal = head->ordinal;
@@ -570,6 +571,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	}
 
 	/* encrypt before HMAC */
+#ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->attrs & TPM2_SA_DECRYPT) {
 		u16 len;
 
@@ -587,6 +589,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 		/* reset p to beginning of parameters for HMAC */
 		offset_p -= 2;
 	}
+#endif
 
 	sha256_init(&sctx);
 	/* ordinal is already BE */
@@ -600,9 +603,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	sha256_final(&sctx, cphash);
 
 	/* now calculate the hmac */
-	hmac_sha256_init_usingrawkey(&hctx, auth->session_key,
-				     sizeof(auth->session_key) +
-					     auth->passphrase_len);
+	tpm2_auth_hmac_init(&hctx, auth);
 	hmac_sha256_update(&hctx, cphash, sizeof(cphash));
 	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
 	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
@@ -722,9 +723,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	sha256_final(&sctx, rphash);
 
 	/* now calculate the hmac */
-	hmac_sha256_init_usingrawkey(&hctx, auth->session_key,
-				     sizeof(auth->session_key) +
-					     auth->passphrase_len);
+	tpm2_auth_hmac_init(&hctx, auth);
 	hmac_sha256_update(&hctx, rphash, sizeof(rphash));
 	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
 	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
@@ -738,6 +737,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	rc = 0;
 
 	/* now do response decryption */
+#ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->attrs & TPM2_SA_ENCRYPT) {
 		/* need key and IV */
 		tpm2_KDFa(auth->session_key, SHA256_DIGEST_SIZE
@@ -755,6 +755,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 			       &buf->data[offset_p], len,
 			       auth->scratch + AES_KEY_BYTES);
 	}
+#endif
 
  out:
 	if ((auth->attrs & TPM2_SA_CONTINUE_SESSION) == 0) {
@@ -796,6 +797,7 @@ void tpm2_end_auth_session(struct tpm_chip *chip)
 }
 EXPORT_SYMBOL(tpm2_end_auth_session);
 
+#ifdef CONFIG_TCG_TPM2_HMAC
 static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
 					 struct tpm_buf *buf)
 {
@@ -895,6 +897,7 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	}
 
 	auth->session = TPM_HEADER_SIZE;
+	auth->salted = true;
 
 	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
 	/* salt key handle */
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index a169db8005e6..59f197a46de4 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -165,8 +165,8 @@ struct tpm_chip {
 	u8 null_key_name[TPM2_NULL_NAME_SIZE];
 	u8 null_ec_key_x[EC_PT_SZ];
 	u8 null_ec_key_y[EC_PT_SZ];
-	struct tpm2_auth *auth;
 #endif
+	struct tpm2_auth *auth;
 };
 
 static inline struct tpm_buf *tpm_chip_buf(struct tpm_chip *chip)
@@ -300,11 +300,7 @@ static inline void tpm_buf_append_empty_auth(struct tpm_buf *buf, u32 handle)
 
 static inline struct tpm2_auth *tpm2_chip_auth(struct tpm_chip *chip)
 {
-#ifdef CONFIG_TCG_TPM2_HMAC
 	return chip->auth;
-#else
-	return NULL;
-#endif
 }
 
 int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
@@ -316,36 +312,17 @@ void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
 			 u8 *passphrase, int passphraselen);
 
 #ifdef CONFIG_TCG_TPM2_HMAC
-
 int tpm2_start_auth_session(struct tpm_chip *chip);
-int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf);
-int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
-				int rc);
-void tpm2_end_auth_session(struct tpm_chip *chip);
 #else
-#include <linux/unaligned.h>
-
 static inline int tpm2_start_auth_session(struct tpm_chip *chip)
 {
 	return 0;
 }
-static inline void tpm2_end_auth_session(struct tpm_chip *chip)
-{
-}
-
-static inline int tpm_buf_fill_hmac_session(struct tpm_chip *chip,
-					    struct tpm_buf *buf)
-{
-	return 0;
-}
+#endif
 
-static inline int tpm_buf_check_hmac_response(struct tpm_chip *chip,
-					      struct tpm_buf *buf,
-					      int rc)
-{
-	return rc;
-}
-#endif	/* CONFIG_TCG_TPM2_HMAC */
+int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf);
+int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf, int rc);
+void tpm2_end_auth_session(struct tpm_chip *chip);
 
 int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name);
 
-- 
2.47.3


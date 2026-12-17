Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551515;
	b=esXkDPND0kLQak9yjN9WztgA+9WhUyE8Macmh37g3e0AWdAJbPIgPE4hUDULEWoAQfHM
	 MsOL5xExCPJdM1k5mkkgmyJmubNQTNhvYcA2Y2rRR+VpCg89U2OIlUcBSvI0gX05GDWBI
	 2O1NIH6Fb+D4Dl3zQiT/v6xeb0e1NHT2NjBTKoXG6OyT+JApu8naAtq/BNrGrFTJKVGWT
	 IoQNTTBEIF1vdHT1lPmw/j9LsNpinRciC/gGzT+yTVuDcJ7WCxHVXylw9QRotTxGj96dC
	 97ly7C5P4eg8dBxZDfLSVTMXYq2E7esujP9KioiFNYISchKrSpPvlsl2TgVRROLhIbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KWMA++nlL1dybJF1UIy8MjXRy/Pp5MnVsTOOE+TlG9Q=;
	b=gD/FiqbR3NB+FhHFYJHGHa9bn3run8HtUAchBXp0mEXfsGHUNvZTO65Fu1yYqLQ5lwTQ
	 ZpzVcm/8RFcobYeMzEr6g+2aqXf2ewApXRggcNggEgJ7wUKjge2HsTXYGleb+JnD787Mm
	 Vz6IwRFOm0zykeYNPtjAPZnTedEkvq1qZUUEXbmq3kAELpoFA29MU+T0vOvJrFECqauXw
	 rjVC6Tn6ns+IHNo0rnm0mLSdnOB7na/rHwOXvtB3na+pxOMoczXY3knuB9OR0lScp5/mT
	 VpiV8lVzSYSidg0oQkg6CguS3Iz/vHDzzd3ArkJTO7WfsNH5qXIAVtuko/UVCF7l2Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZzNrYrY/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3F456606A323;
	Thu, 17 Dec 2026 23:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzNrYrY/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6917B1F000D9;
	Thu, 17 Dec 2026 23:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551515;
	bh=KWMA++nlL1dybJF1UIy8MjXRy/Pp5MnVsTOOE+TlG9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZzNrYrY/60p1oBfEOruXI2k0gk2dRUEY3JXgF1DR67CkFqcUMyBlOWlMhB/NuER6U
	 gOrUOiByujuhlU7V+EgxRZMZJgfdOKESve7DGeGal5RvsKWWnolVmRufMpg0VR2mO2
	 6lW1eYedfsQcurTYoA3XNaFDaC4FVYwV/v5OgF74wYFe/PFHOmKOIRHrlDhTCywO3l
	 QVlDiXkel2xjVEFm/LjutaYv//lovzwyprdXHBfLgioe1V+nUnC5WjOvv6quHgC57j
	 QEB4L2KlbBdXAZ+qGWFoWnz7xZyo6zyfg8jR1GdbbaNiI+s0fZA//Fha2zDCMtXxcg
	 KcT5SYJWfoWfQ==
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
Subject: [PATCH v5 10/38] tpm2-sessions: Decouple session HMACs from bus encryption
Date: Fri, 18 Dec 2026 01:50:38 +0200
Message-ID: <20261217235106.2732079-11-jarkko@kernel.org>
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

PolicyAuthValue requires an HMAC even without bus protection. Build
Name lookup and HMAC support independently of CONFIG_TCG_TPM2_HMAC.
Keep salt and AES state conditional on bus protection.

  salted:    sessionValue = sessionKey || authValue
  unsalted:  sessionValue = authValue

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/Kconfig         |  4 +--
 drivers/char/tpm/tpm-chip.c      |  2 --
 drivers/char/tpm/tpm2-cmd.c      |  2 --
 drivers/char/tpm/tpm2-sessions.c | 59 ++++++++++++++++----------------
 include/linux/tpm.h              | 33 +++---------------
 5 files changed, 36 insertions(+), 64 deletions(-)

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
index 5620ec629da9..c083cde80eb1 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -687,7 +687,6 @@ int tpm2_find_cc(struct tpm_chip *chip, u32 cc)
 	return -1;
 }
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 /*
  * Name Size based on TPM algorithm (assumes no hash bigger than 255)
  */
@@ -765,4 +764,3 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 	return name_size_alg;
 }
 EXPORT_SYMBOL_GPL(tpm2_read_public);
-#endif /* CONFIG_TCG_TPM2_HMAC */
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index dd38fd3e5113..b20e301f1d83 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -104,15 +104,6 @@ struct tpm2_auth {
 	 */
 	u8 our_nonce[SHA256_DIGEST_SIZE];
 	u8 tpm_nonce[SHA256_DIGEST_SIZE];
-	/*
-	 * the salt is only used across the session command/response
-	 * after that it can be used as a scratch area
-	 */
-	union {
-		u8 salt[EC_PT_SZ];
-		/* scratch for key + IV */
-		u8 scratch[AES_KEY_BYTES + AES_BLOCK_SIZE];
-	};
 	/*
 	 * the session key and passphrase are the same size as the
 	 * name digest (sha256 again).  The session key is constant
@@ -126,10 +117,10 @@ struct tpm2_auth {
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
@@ -138,6 +129,14 @@ struct tpm2_auth {
 	 */
 	u8 name[AUTH_MAX_NAMES][TPM2_MAX_NAME_SIZE];
 	u16 name_size_tbl[AUTH_MAX_NAMES];
+#ifdef CONFIG_TCG_TPM2_HMAC
+	/* Reuse the salt storage for the key and IV after session setup. */
+	union {
+		u8 salt[EC_PT_SZ];
+		u8 scratch[AES_KEY_BYTES + AES_BLOCK_SIZE];
+	};
+	struct aes_enckey aes_key;
+#endif
 };
 
 /**
@@ -160,17 +159,14 @@ struct tpm2_auth {
 int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
 			u32 handle, u8 *name, u16 name_size)
 {
-#ifdef CONFIG_TCG_TPM2_HMAC
 	struct tpm2_auth *auth;
 	int slot;
-#endif
 
 	if (!tpm2_chip_auth(chip)) {
 		tpm_buf_append_handle(buf, handle);
 		return 0;
 	}
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 	slot = (tpm_buf_length(buf) - TPM_HEADER_SIZE) / 4;
 	if (slot >= AUTH_MAX_NAMES) {
 		dev_err(&chip->dev, "too many handles\n");
@@ -189,14 +185,11 @@ int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
 	auth->session += 4;
 	memcpy(auth->name[slot], name, name_size);
 	auth->name_size_tbl[slot] = name_size;
-#endif
 	return 0;
 
-#ifdef CONFIG_TCG_TPM2_HMAC
 err:
 	tpm2_end_auth_session(chip);
 	return -EIO;
-#endif
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_name);
 
@@ -255,18 +248,15 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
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
 
@@ -309,7 +299,6 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 	/* and put a placeholder for the hmac */
 	tpm_buf_append_u16(buf, SHA256_DIGEST_SIZE);
 	tpm_buf_append(buf, nonce, SHA256_DIGEST_SIZE);
-#endif
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
 
@@ -472,6 +461,16 @@ static int tpm_buf_append_salt(struct tpm_buf *buf, struct tpm_chip *chip,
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
@@ -503,10 +502,8 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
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
@@ -567,6 +564,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	}
 
 	/* encrypt before HMAC */
+#ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->attrs & TPM2_SA_DECRYPT) {
 		u16 len;
 
@@ -584,6 +582,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 		/* reset p to beginning of parameters for HMAC */
 		offset_p -= 2;
 	}
+#endif
 
 	sha256_init(&sctx);
 	/* ordinal is already BE */
@@ -597,9 +596,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	sha256_final(&sctx, cphash);
 
 	/* now calculate the hmac */
-	hmac_sha256_init_usingrawkey(&hctx, auth->session_key,
-				     sizeof(auth->session_key) +
-					     auth->passphrase_len);
+	tpm2_auth_hmac_init(&hctx, auth);
 	hmac_sha256_update(&hctx, cphash, sizeof(cphash));
 	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
 	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
@@ -719,9 +716,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	sha256_final(&sctx, rphash);
 
 	/* now calculate the hmac */
-	hmac_sha256_init_usingrawkey(&hctx, auth->session_key,
-				     sizeof(auth->session_key) +
-					     auth->passphrase_len);
+	tpm2_auth_hmac_init(&hctx, auth);
 	hmac_sha256_update(&hctx, rphash, sizeof(rphash));
 	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
 	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
@@ -735,6 +730,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	rc = 0;
 
 	/* now do response decryption */
+#ifdef CONFIG_TCG_TPM2_HMAC
 	if (auth->attrs & TPM2_SA_ENCRYPT) {
 		/* need key and IV */
 		tpm2_KDFa(auth->session_key, SHA256_DIGEST_SIZE
@@ -752,6 +748,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 			       &buf->data[offset_p], len,
 			       auth->scratch + AES_KEY_BYTES);
 	}
+#endif
 
  out:
 	if ((auth->attrs & TPM2_SA_CONTINUE_SESSION) == 0) {
@@ -793,6 +790,7 @@ void tpm2_end_auth_session(struct tpm_chip *chip)
 }
 EXPORT_SYMBOL(tpm2_end_auth_session);
 
+#ifdef CONFIG_TCG_TPM2_HMAC
 static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
 					 struct tpm_buf *buf)
 {
@@ -892,6 +890,7 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	}
 
 	auth->session = TPM_HEADER_SIZE;
+	auth->salted = true;
 
 	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
 	/* salt key handle */
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 55e4773c7619..d940a98822c7 100644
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
 
 /**
@@ -309,11 +309,7 @@ static inline void tpm_buf_append_empty_auth(struct tpm_buf *buf, u32 handle)
 
 static inline struct tpm2_auth *tpm2_chip_auth(struct tpm_chip *chip)
 {
-#ifdef CONFIG_TCG_TPM2_HMAC
 	return chip->auth;
-#else
-	return NULL;
-#endif
 }
 
 int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
@@ -325,36 +321,17 @@ void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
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


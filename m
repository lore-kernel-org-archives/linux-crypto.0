Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551519;
	b=TMGbxYOymJx705Jm5n+GoZPvyRDSvhDh8twtYQ1G3hGGa56q4SGdnvJJUo9RW9SVAvHF
	 aHILwvLVkN3Haroj/KQldI2MokhHcKZmS6MBioqKDuItrreyaRpfG1V3MDZY/FlDQOFC9
	 2n0WcmGnjGY9en0znQoJmrfdWw81ockz2iJYr8T9zjRJAdgUIZ5xlh1BJQMSt8wGgGmvf
	 ANCUmwijhtkVObvkBdDdHXrH59ePOJqmGpg/9Aj/B+BXpIC6kyeIbIa+BCfowhF9CrelC
	 EpQr4MiDbb0mklCK9DVQ9DsSvsuTNhh0YzxVI5Us7sYyz0RBCpGG1K2+ZM+1sMH4eHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551519;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZntIaCkGaXi10NbjVrFnUiPsknptv4L05IJ4ewN2daw=;
	b=iyMzdP/hyhTiEt1nsWUJD0kzbO5tNqnOoyX60UjyvqQbHnd/8h3sqmqWOlFm9yiBioR2
	 Bd9qjPCpY4nFTnYXGmZo1INQNhHQBNon/S/g3K0P364bgSohqotx/rDmFDMzFBkL090l4
	 vFjGkRfrfQWRJKsDDbeA4pQAXbuIQhNDSvEB7rW/O6HfL2EqdZaAKruaeHGqxQr4uQ1mj
	 o63wpG4WSOsGeTivALHFhjUQSNxF03zQgcQxD86cnE5s7jxM7+5oRXh2EgAQ+REQA4+Ho
	 GTFZQxVEOeji0c70h3Jlx+7HOBQWxe5GLTL28ylubfl9KU90ZsXOXLcCzoTb0Qb3zmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ez+VDQqf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4AA19606A682;
	Thu, 17 Dec 2026 23:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ez+VDQqf
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 369001F000D9;
	Thu, 17 Dec 2026 23:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551518;
	bh=ZntIaCkGaXi10NbjVrFnUiPsknptv4L05IJ4ewN2daw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ez+VDQqfzAnj7bLtSpdQPK1epGj+q77neyK3KVeoQ4hfXODt8XLKQ1hfep7KnfOXv
	 ZAfU6aDFCTkPqXJ6pLyGU6+2Ma3med4XaLOxLGqoTyg2fkVJNMrNUEhwZGhCY0QmFH
	 qFZQOeDQCaEk/PmXx9AeQ3qMOTH7RR15lX6dhVYx5BA759lrBwRlZ1csrO7pSbyBVA
	 lr2V/c1zwqsl7XSOeBkZuZ1Qky/JDDwjeIWLCNaJCQQRab9dzVGvF0Ki32R3t/IVcS
	 fP3sMzra2Bpr175J+8E2Xp+EJNCGmJ7XihyXCE/pyM3n4QkrcZwn/XsT1nyxUJHaq+
	 iQeucR9kvyHpA==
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
Subject: [PATCH v5 11/38] tpm: Handle session HMACs in tpm_transmit_cmd()
Date: Fri, 18 Dec 2026 01:50:39 +0200
Message-ID: <20261217235106.2732079-12-jarkko@kernel.org>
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

Five callers compute and check session HMACs. A cached session alone
does not tell the transmit path which commands need them.

Mark the buffer when appending an HMAC session. Compute the command HMAC
and verify the reply in tpm_transmit_cmd(), following tpm2-device's
TpmDevice::transmit_authorized_with(). Cache the response handle bit to
avoid a second command table lookup.

Link: https://github.com/puavo-org/tpm2-library/tree/main/crates/device
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-interface.c          |  55 +++++---
 drivers/char/tpm/tpm.h                    |  13 ++
 drivers/char/tpm/tpm2-cmd.c               |  26 +---
 drivers/char/tpm/tpm2-sessions.c          | 150 +++++-----------------
 include/linux/tpm.h                       |  28 +---
 include/linux/tpm_buf.h                   |   1 +
 security/keys/trusted-keys/trusted_tpm2.c |  41 +-----
 7 files changed, 102 insertions(+), 212 deletions(-)

diff --git a/drivers/char/tpm/tpm-interface.c b/drivers/char/tpm/tpm-interface.c
index 436d0aa702f1..e52d580d49bc 100644
--- a/drivers/char/tpm/tpm-interface.c
+++ b/drivers/char/tpm/tpm-interface.c
@@ -292,40 +292,59 @@ ssize_t tpm_transmit(struct tpm_chip *chip, u8 *buf, size_t bufsiz)
 }
 
 /**
- * tpm_transmit_cmd - send a TPM command to the device
+ * tpm_transmit_cmd - send a TPM command and verify its response
  * @chip:			a TPM chip to use
  * @min_rsp_body_length:	minimum expected length of response body
  * @desc:			command description used in the error message
  *
- * Return:
- * * 0		- OK
- * * -errno	- A system error
- * * TPM_RC	- A TPM error
+ * If tpm_buf_append_hmac_session() added an HMAC session, finalize the
+ * command HMAC before transmission and verify the response before returning.
+ *
+ * Return: 0 on success, a positive TPM response code or a negative error code.
  */
 ssize_t tpm_transmit_cmd(struct tpm_chip *chip, size_t min_rsp_body_length, const char *desc)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
+	bool hmac = buf->flags & TPM_BUF_HMAC;
 	const struct tpm_header *header;
 	ssize_t len;
-	int err;
+	int rc;
+
+	if (buf->flags & TPM_BUF_INVALID) {
+		if (hmac)
+			tpm2_end_auth_session(chip);
+		return -E2BIG;
+	}
+
+	if (hmac) {
+		rc = tpm_buf_fill_hmac_session(chip, buf);
+		if (rc)
+			return rc;
+	}
 
 	len = tpm_transmit(chip, buf->data, buf->capacity);
-	if (len < 0)
-		return len;
+	if (len < 0) {
+		rc = len;
+		goto out;
+	}
 
 	header = (const struct tpm_header *)buf->data;
-	err = be32_to_cpu(header->return_code);
-	if (err != 0 && err != TPM_ERR_DISABLED && err != TPM_ERR_DEACTIVATED
-	    && err != TPM2_RC_TESTING && desc)
-		dev_err(&chip->dev, "%s: TPM error %d\n", desc, err);
-	if (err)
-		return err;
+	rc = be32_to_cpu(header->return_code);
+	if (rc) {
+		if (desc && rc != TPM_ERR_DISABLED && rc != TPM_ERR_DEACTIVATED &&
+		    rc != TPM2_RC_TESTING)
+			dev_err(&chip->dev, "%s: TPM error %d\n", desc, rc);
+		goto out;
+	}
 
 	if (len < min_rsp_body_length + TPM_HEADER_SIZE)
-		return -EFAULT;
-
-	buf->length = len;
-	return 0;
+		rc = -EFAULT;
+	else
+		buf->length = len;
+out:
+	if (hmac)
+		return tpm_buf_check_hmac_response(chip, buf, rc);
+	return rc;
 }
 EXPORT_SYMBOL_GPL(tpm_transmit_cmd);
 
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index ee4b008c037a..6fc695799480 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -63,6 +63,15 @@ void tpm_buf_init_sized(struct tpm_buf *buf, u16 buf_size);
 int tpm_get_timeouts(struct tpm_chip *);
 int tpm_auto_startup(struct tpm_chip *chip);
 
+static inline void tpm_buf_append_empty_auth(struct tpm_buf *buf, u32 handle)
+{
+	tpm_buf_append_u32(buf, 9);		/* total length of auth */
+	tpm_buf_append_u32(buf, handle);
+	tpm_buf_append_u16(buf, 0);		/* nonce len */
+	tpm_buf_append_u8(buf, 0);		/* attributes */
+	tpm_buf_append_u16(buf, 0);		/* hmac len */
+}
+
 int tpm1_pm_suspend(struct tpm_chip *chip, u32 tpm_suspend_pcr);
 int tpm1_auto_startup(struct tpm_chip *chip);
 int tpm1_do_selftest(struct tpm_chip *chip);
@@ -142,6 +151,10 @@ void tpm_bios_log_teardown(struct tpm_chip *chip);
 int tpm_dev_common_init(void);
 void tpm_dev_common_exit(void);
 
+int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf);
+int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
+				int rc);
+
 #ifdef CONFIG_TCG_TPM2_HMAC
 int tpm2_sessions_init(struct tpm_chip *chip);
 #else
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index c083cde80eb1..0e545b8ddcc1 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -185,13 +185,13 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 	if (!disable_pcr_integrity) {
 		__be32 pcr_idx_be = cpu_to_be32(pcr_idx);
 
-		rc = tpm_buf_append_name(chip, buf, pcr_idx, (u8 *)&pcr_idx_be, sizeof(pcr_idx_be));
+		rc = tpm_buf_append_name(chip, pcr_idx, &pcr_idx_be, sizeof(pcr_idx_be));
 		if (rc)
 			return rc;
-		tpm_buf_append_hmac_session(chip, buf, 0, NULL, 0);
+		tpm_buf_append_hmac_session(chip, 0, NULL, 0);
 	} else {
 		tpm_buf_append_handle(buf, pcr_idx);
-		tpm_buf_append_auth(chip, buf, NULL, 0);
+		tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
 	}
 
 	tpm_buf_append_u32(buf, chip->nr_allocated_banks);
@@ -202,17 +202,7 @@ int tpm2_pcr_extend(struct tpm_chip *chip, u32 pcr_idx,
 			       chip->allocated_banks[i].digest_size);
 	}
 
-	if (!disable_pcr_integrity) {
-		rc = tpm_buf_fill_hmac_session(chip, buf);
-		if (rc)
-			return rc;
-	}
-
-	rc = tpm_transmit_cmd(chip, 0, "TPM2_PCR_Extend");
-	if (!disable_pcr_integrity)
-		rc = tpm_buf_check_hmac_response(chip, buf, rc);
-
-	return rc;
+	return tpm_transmit_cmd(chip, 0, "TPM2_PCR_Extend");
 }
 
 /**
@@ -252,20 +242,14 @@ int tpm2_get_random(struct tpm_chip *chip, u8 *dest, size_t max)
 
 	for (;;) {
 		if (tag == TPM2_ST_SESSIONS)
-			tpm_buf_append_hmac_session(chip, buf,
+			tpm_buf_append_hmac_session(chip,
 						    TPM2_SA_ENCRYPT |
 						    TPM2_SA_CONTINUE_SESSION,
 						    NULL, 0);
 		tpm_buf_append_u16(buf, num_bytes);
-		err = tpm_buf_fill_hmac_session(chip, buf);
-		if (err) {
-			tpm2_end_auth_session(chip);
-			return err;
-		}
 
 		err = tpm_transmit_cmd(chip, offsetof(struct tpm2_get_random_out, buffer),
 				       "TPM2_GetRandom");
-		err = tpm_buf_check_hmac_response(chip, buf, err);
 		if (err) {
 			if (err > 0)
 				err = -EIO;
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index b20e301f1d83..f364056eb45b 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -30,37 +30,6 @@
  * with and thus all sessions must have been cryptographically secure.
  * To assist with this, the initial NULL seed public key name is made
  * available in a sysfs file.
- *
- * Use of these functions:
- *
- * The design is all the crypto, hash and hmac gunk is confined in this
- * file and never needs to be seen even by the kernel internal user.  To
- * the user there's an init function tpm2_sessions_init() that needs to
- * be called once per TPM which generates the NULL seed primary key.
- *
- * These are the usage functions:
- *
- * tpm2_end_auth_session() kills the session and frees the resources.
- *	Under normal operation this function is done by
- *	tpm_buf_check_hmac_response(), so this is only to be used on
- *	error legs where the latter is not executed.
- * tpm_buf_append_name() to add a handle to the buffer.  This must be
- *	used in place of the usual tpm_buf_append_u32() for adding
- *	handles because handles have to be processed specially when
- *	calculating the HMAC.  In particular, for NV, volatile and
- *	permanent objects you now need to provide the name.
- * tpm_buf_append_hmac_session() which appends the hmac session to the
- *	buf in the same way tpm_buf_append_auth does().
- * tpm_buf_fill_hmac_session() This calculates the correct hash and
- *	places it in the buffer.  It must be called after the complete
- *	command buffer is finalized so it can fill in the correct HMAC
- *	based on the parameters.
- * tpm_buf_check_hmac_response() which checks the session response in
- *	the buffer and calculates what it should be.  If there's a
- *	mismatch it will log a warning and return an error.  If
- *	tpm_buf_append_hmac_session() did not specify
- *	TPM_SA_CONTINUE_SESSION then the session will be closed (if it
- *	hasn't been consumed) and the auth structure freed.
  */
 
 #include "tpm.h"
@@ -119,6 +88,7 @@ struct tpm2_auth {
 	int passphrase_len;
 	/* saved session attributes: */
 	u8 attrs;
+	bool has_rhandle;
 	__be32 ordinal;
 	bool salted;
 
@@ -142,7 +112,6 @@ struct tpm2_auth {
 /**
  * tpm_buf_append_name() - Append a handle and store TPM name
  * @chip:	TPM chip to use.
- * @buf:	TPM buffer containing the TPM command in-transit.
  * @handle:	TPM handle to be appended.
  * @name:	TPM name of the handle.
  * @name_size:	Size of the TPM name.
@@ -156,9 +125,10 @@ struct tpm2_auth {
  *
  * Return: 0 on success or ``-EIO`` on failure.
  */
-int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
-			u32 handle, u8 *name, u16 name_size)
+int tpm_buf_append_name(struct tpm_chip *chip, u32 handle,
+			const void *name, u16 name_size)
 {
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	struct tpm2_auth *auth;
 	int slot;
 
@@ -193,8 +163,7 @@ int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append_name);
 
-void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
-			 u8 *passphrase, int passphrase_len)
+static void tpm_buf_append_auth(struct tpm_buf *buf, const u8 *passphrase, int passphrase_len)
 {
 	/* offset tells us where the sessions area begins */
 	int offset = buf->handles * 4 + TPM_HEADER_SIZE;
@@ -221,42 +190,33 @@ void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
 /**
  * tpm_buf_append_hmac_session() - Append a TPM session element
  * @chip: the TPM chip structure
- * @buf: The buffer to be appended
  * @attributes: The session attributes
  * @passphrase: The session authority (NULL if none)
  * @passphrase_len: The length of the session authority (0 if none)
  *
- * This fills in a session structure in the TPM command buffer, except
- * for the HMAC which cannot be computed until the command buffer is
- * complete.  The type of session is controlled by the @attributes,
- * the main ones of which are TPM2_SA_CONTINUE_SESSION which means the
- * session won't terminate after tpm_buf_check_hmac_response(),
- * TPM2_SA_DECRYPT which means this buffers first parameter should be
- * encrypted with a session key and TPM2_SA_ENCRYPT, which means the
- * response buffer's first parameter needs to be decrypted (confusing,
- * but the defines are written from the point of view of the TPM).
- *
- * Any session appended by this command must be finalized by calling
- * tpm_buf_fill_hmac_session() otherwise the HMAC will be incorrect
- * and the TPM will reject the command.
- *
- * As with most tpm_buf operations, success is assumed because failure
- * will be caused by an incorrect programming model and indicated by a
- * kernel message.
+ * Reserve space for the HMAC. tpm_transmit_cmd() computes it after all
+ * command parameters have been appended and verifies the response HMAC.
+ * TPM2_SA_DECRYPT encrypts the first command parameter and TPM2_SA_ENCRYPT
+ * decrypts the first response parameter.
  */
-void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
-				 u8 attributes, u8 *passphrase,
-				 int passphrase_len)
+void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
+				 const u8 *passphrase, int passphrase_len)
 {
+	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u8 nonce[SHA256_DIGEST_SIZE];
 	struct tpm2_auth *auth;
 	u32 len;
 
-	if (!tpm2_chip_auth(chip)) {
-		tpm_buf_append_auth(chip, buf, passphrase, passphrase_len);
+	if (!IS_ENABLED(CONFIG_TCG_TPM2_HMAC) && !tpm2_chip_auth(chip)) {
+		tpm_buf_append_auth(buf, passphrase, passphrase_len);
 		return;
 	}
 
+	buf->flags |= TPM_BUF_HMAC;
+	auth = chip->auth;
+	if (!auth)
+		return;
+
 	/* The first write to /dev/tpm{rm0} will flush the session. */
 	attributes |= TPM2_SA_CONTINUE_SESSION;
 
@@ -267,7 +227,6 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 	while (passphrase && passphrase_len > 0 && passphrase[passphrase_len - 1] == '\0')
 		passphrase_len--;
 
-	auth = chip->auth;
 	auth->attrs = attributes;
 	auth->passphrase_len = passphrase_len;
 	if (passphrase_len)
@@ -278,6 +237,7 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
 		len = get_unaligned_be32(&buf->data[auth->session]);
 		if (4 + len + auth->session != tpm_buf_length(buf)) {
 			WARN(1, "session length mismatch, cannot append");
+			buf->flags |= TPM_BUF_INVALID;
 			return;
 		}
 
@@ -503,7 +463,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	int ret;
 
 	if (!auth)
-		return IS_ENABLED(CONFIG_TCG_TPM2_HMAC) ? -EIO : 0;
+		return -EIO;
 
 	/* save the command code in BE format */
 	auth->ordinal = head->ordinal;
@@ -518,6 +478,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	}
 
 	attrs = chip->cc_attrs_tbl[i];
+	auth->has_rhandle = attrs & BIT(TPM2_CC_ATTR_RHANDLE);
 
 	handles = (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
 	if (handles > AUTH_MAX_NAMES) {
@@ -608,76 +569,39 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf)
 	tpm2_end_auth_session(chip);
 	return ret;
 }
-EXPORT_SYMBOL(tpm_buf_fill_hmac_session);
 
 /**
  * tpm_buf_check_hmac_response() - check the TPM return HMAC for correctness
  * @chip: the TPM chip structure
  * @buf: the original command buffer (which now contains the response)
- * @rc: the return code from tpm_transmit_cmd
- *
- * If @rc is non zero, @buf may not contain an actual return, so @rc
- * is passed through as the return and the session cleaned up and
- * de-allocated if required (this is required if
- * TPM2_SA_CONTINUE_SESSION was not specified as a session flag).
- *
- * If @rc is zero, the response HMAC is computed against the returned
- * @buf and matched to the TPM one in the session area.  If there is a
- * mismatch, an error is logged and -EINVAL returned.
- *
- * The reason for this is that the command issue and HMAC check
- * sequence should look like:
- *
- *	rc = tpm_transmit_cmd(...);
- *	rc = tpm_buf_check_hmac_response(&buf, auth, rc);
- *	if (rc)
- *		...
+ * @rc: transport or TPM status
  *
- * Which is easily layered into the current contrl flow.
- *
- * Returns: 0 on success or an error.
+ * Return: The original error, or the result of verifying the response.
  */
 int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 				int rc)
 {
 	struct tpm_header *head = (struct tpm_header *)buf->data;
 	struct tpm2_auth *auth = chip->auth;
-	off_t offset_s, offset_p;
+	u16 tag = be16_to_cpu(head->tag);
 	u8 rphash[SHA256_DIGEST_SIZE];
-	u32 attrs, cc;
-	struct sha256_ctx sctx;
 	struct hmac_sha256_ctx hctx;
-	u16 tag = be16_to_cpu(head->tag);
-	int parm_len, len, i, handles;
-
-	if (!auth)
-		return rc;
-
-	cc = be32_to_cpu(auth->ordinal);
-
-	if (auth->session >= TPM_HEADER_SIZE) {
-		WARN(1, "tpm session not filled correctly\n");
-		goto out;
-	}
+	off_t offset_s, offset_p;
+	struct sha256_ctx sctx;
+	int parm_len, len, i;
 
-	if (rc != 0)
-		/* pass non success rc through and close the session */
+	if (rc)
 		goto out;
 
 	rc = -EINVAL;
+	if (WARN_ON_ONCE(auth->session >= TPM_HEADER_SIZE))
+		goto out;
 	if (tag != TPM2_ST_SESSIONS) {
 		dev_err(&chip->dev, "TPM: HMAC response check has no sessions tag\n");
 		goto out;
 	}
 
-	i = tpm2_find_cc(chip, cc);
-	if (i < 0)
-		goto out;
-	attrs = chip->cc_attrs_tbl[i];
-	handles = (attrs >> TPM2_CC_ATTR_RHANDLE) & 1;
-
-	/* point to area beyond handles */
-	offset_s = TPM_HEADER_SIZE + handles * 4;
+	offset_s = TPM_HEADER_SIZE + (auth->has_rhandle ? sizeof(u32) : 0);
 	parm_len = tpm_buf_read_u32(buf, &offset_s);
 	offset_p = offset_s;
 	offset_s += parm_len;
@@ -696,7 +620,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 		goto out;
 	memcpy(auth->tpm_nonce, &buf->data[offset_s], len);
 	offset_s += len;
-	attrs = tpm_buf_read_u8(buf, &offset_s);
+	tpm_buf_read_u8(buf, &offset_s);
 	len = tpm_buf_read_u16(buf, &offset_s);
 	if (offset_s + len != tpm_buf_length(buf))
 		goto out;
@@ -765,17 +689,13 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 
 	return rc;
 }
-EXPORT_SYMBOL(tpm_buf_check_hmac_response);
 
 /**
  * tpm2_end_auth_session() - kill the allocated auth session
  * @chip: the TPM chip structure
  *
- * ends the session started by tpm2_start_auth_session and frees all
- * the resources.  Under normal conditions,
- * tpm_buf_check_hmac_response() will correctly end the session if
- * required, so this function is only for use in error legs that will
- * bypass the normal invocation of tpm_buf_check_hmac_response().
+ * Flush the session started by tpm2_start_auth_session() and free its
+ * resources. Do nothing if there is no active session.
  */
 void tpm2_end_auth_session(struct tpm_chip *chip)
 {
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index d940a98822c7..98be3fcff836 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -265,16 +265,6 @@ extern int tpm_get_random(struct tpm_chip *chip, u8 *data, size_t max);
 extern struct tpm_chip *tpm_default_chip(void);
 void tpm2_flush_context(struct tpm_chip *chip, u32 handle);
 int tpm2_find_hash_alg(unsigned int crypto_id);
-
-static inline void tpm_buf_append_empty_auth(struct tpm_buf *buf, u32 handle)
-{
-	/* simple authorization for empty auth */
-	tpm_buf_append_u32(buf, 9);		/* total length of auth */
-	tpm_buf_append_u32(buf, handle);
-	tpm_buf_append_u16(buf, 0);		/* nonce len */
-	tpm_buf_append_u8(buf, 0);		/* attributes */
-	tpm_buf_append_u16(buf, 0);		/* hmac len */
-}
 #else
 static inline int tpm_is_tpm2(struct tpm_chip *chip)
 {
@@ -301,10 +291,6 @@ static inline struct tpm_chip *tpm_default_chip(void)
 {
 	return NULL;
 }
-
-static inline void tpm_buf_append_empty_auth(struct tpm_buf *buf, u32 handle)
-{
-}
 #endif
 
 static inline struct tpm2_auth *tpm2_chip_auth(struct tpm_chip *chip)
@@ -312,13 +298,10 @@ static inline struct tpm2_auth *tpm2_chip_auth(struct tpm_chip *chip)
 	return chip->auth;
 }
 
-int tpm_buf_append_name(struct tpm_chip *chip, struct tpm_buf *buf,
-			u32 handle, u8 *name, u16 name_size);
-void tpm_buf_append_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf,
-				 u8 attributes, u8 *passphrase,
-				 int passphraselen);
-void tpm_buf_append_auth(struct tpm_chip *chip, struct tpm_buf *buf,
-			 u8 *passphrase, int passphraselen);
+int tpm_buf_append_name(struct tpm_chip *chip, u32 handle,
+			const void *name, u16 name_size);
+void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
+				 const u8 *passphrase, int passphrase_len);
 
 #ifdef CONFIG_TCG_TPM2_HMAC
 int tpm2_start_auth_session(struct tpm_chip *chip);
@@ -329,10 +312,7 @@ static inline int tpm2_start_auth_session(struct tpm_chip *chip)
 }
 #endif
 
-int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf);
-int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf, int rc);
 void tpm2_end_auth_session(struct tpm_chip *chip);
-
 int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name);
 
 #endif
diff --git a/include/linux/tpm_buf.h b/include/linux/tpm_buf.h
index 17a773ea395d..28b92515db72 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -29,6 +29,7 @@ enum tpm_buf_flags {
 	TPM_BUF_TPM2B		= BIT(0),
 	/* The buffer is in invalid and unusable state: */
 	TPM_BUF_INVALID		= BIT(1),
+	TPM_BUF_HMAC		= BIT(2),
 };
 
 /*
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 51eb3b438283..e996cd0b4273 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -245,11 +245,11 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 
 	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_CREATE);
 
-	rc = tpm_buf_append_name(chip, buf, private->keyhandle, parent_name, parent_name_size);
+	rc = tpm_buf_append_name(chip, private->keyhandle, parent_name, parent_name_size);
 	if (rc)
 		goto out;
 
-	tpm_buf_append_hmac_session(chip, buf, TPM2_SA_DECRYPT,
+	tpm_buf_append_hmac_session(chip, TPM2_SA_DECRYPT,
 				    private->keyauth, TPM_DIGEST_SIZE);
 
 	/* sensitive */
@@ -284,18 +284,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	/* creation PCR */
 	tpm_buf_append_u32(buf, 0);
 
-	if (buf->flags & TPM_BUF_INVALID) {
-		rc = -E2BIG;
-		tpm2_end_auth_session(chip);
-		goto out;
-	}
-
-	rc = tpm_buf_fill_hmac_session(chip, buf);
-	if (rc)
-		goto out;
-
 	rc = tpm_transmit_cmd(chip, 4, "TPM2_Create");
-	rc = tpm_buf_check_hmac_response(chip, buf, rc);
 	if (rc)
 		goto out;
 
@@ -412,26 +401,16 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 
 	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_LOAD);
 
-	rc = tpm_buf_append_name(chip, buf, private->keyhandle, parent_name, parent_name_size);
+	rc = tpm_buf_append_name(chip, private->keyhandle, parent_name, parent_name_size);
 	if (rc)
 		return rc;
 
-	tpm_buf_append_hmac_session(chip, buf, 0, private->keyauth,
+	tpm_buf_append_hmac_session(chip, 0, private->keyauth,
 				    TPM_DIGEST_SIZE);
 
 	tpm_buf_append(buf, blob, blob_len);
 
-	if (buf->flags & TPM_BUF_INVALID) {
-		tpm2_end_auth_session(chip);
-		return -E2BIG;
-	}
-
-	rc = tpm_buf_fill_hmac_session(chip, buf);
-	if (rc)
-		return rc;
-
 	rc = tpm_transmit_cmd(chip, 4, "TPM2_Load");
-	rc = tpm_buf_check_hmac_response(chip, buf, rc);
 	if (!rc)
 		*blob_handle = be32_to_cpup(
 			(__be32 *)&buf->data[TPM_HEADER_SIZE]);
@@ -477,12 +456,12 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 
 	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_UNSEAL);
 
-	rc = tpm_buf_append_name(chip, buf, blob_handle, blob_name, blob_name_size);
+	rc = tpm_buf_append_name(chip, blob_handle, blob_name, blob_name_size);
 	if (rc)
 		return rc;
 
 	if (!private->policyhandle) {
-		tpm_buf_append_hmac_session(chip, buf, TPM2_SA_ENCRYPT,
+		tpm_buf_append_hmac_session(chip, TPM2_SA_ENCRYPT,
 					    private->blobauth,
 					    private->blobauth_len);
 	} else {
@@ -505,17 +484,11 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 		tpm_buf_append(buf, private->blobauth, private->blobauth_len);
 
 		if (tpm2_chip_auth(chip))
-			tpm_buf_append_hmac_session(chip, buf, TPM2_SA_ENCRYPT,
+			tpm_buf_append_hmac_session(chip, TPM2_SA_ENCRYPT,
 						    NULL, 0);
 	}
 
-	rc = tpm_buf_fill_hmac_session(chip, buf);
-	if (rc)
-		return rc;
-
 	rc = tpm_transmit_cmd(chip, 6, "TPM2_Unseal");
-	rc = tpm_buf_check_hmac_response(chip, buf, rc);
-
 	if (!rc) {
 		data_len = be16_to_cpup(
 			(__be16 *)&buf->data[TPM_HEADER_SIZE + 4]);
-- 
2.47.3


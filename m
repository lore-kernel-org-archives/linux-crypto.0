Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551561;
	b=ziR0W7VECYNqvHZmEbVWnHSj1qRovoMczJflmFvy/0GRwRia6kx/cj6XTBBwMlGeiLjs
	 ocEXDxIgKhemtqo5kQ5+yPCLtCQUSQ9MpzhK51VZj95lxsCW/P71WrHZAiMA+K2PtFxxV
	 l/uoJLKVb59PXnvPcth8XUANe1VO1OImmCC4DrAMLxFz8v8YuG0R982X0k96YkObRiteg
	 u9jplwmv5X1sa9JGEbKIE4NvHloXJXXQ1wdXTgQJYxyTBSrDlW1JCpvJjwXNnEhI67Hgd
	 W68K80l3cWhhg1JItdIoJXApMm0TRrsmFsAMxAkP7BmXtfcxb0Sr4eZY+y5xwlaFPDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=d0/U/HrY4UOrLlPurXI8EuQEjXoPtAOBOGfCpvTE+Pw=;
	b=sAR6jCDk/Z08anFl+O9FAuheMKqn6LWKs70Bi4C3v8QXDVv30Or/Ddz9oDyr/2K2nZMu
	 yVBwMRt8MEnL/rBqpn4lRO4KfmO02mNnmzhLONFGQ5WkbS613Vyf2x9UZYvUNNrrt0JPz
	 KsGMvC28bzTgfpyYvOESYJJFduA9euiR0hmIzMlzqaiu3NskmPud+d3L0kN44+fuMD4Pf
	 FEEaz3Ngeo2y+MwklkajUoaAMeJGG4gATeMO9TmnA1PemwAFBokszkYeiCxXEsaHPf2mW
	 8/ftPLZz1r2DOf/QLDM7bGgmQIS8qUBGxaKyRjAK3AqAg9JWnUb+hMWSEmJBnLOnsWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Du13cfYg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EF309606A332;
	Thu, 17 Dec 2026 23:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Du13cfYg
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DF1121F000E8;
	Thu, 17 Dec 2026 23:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551560;
	bh=d0/U/HrY4UOrLlPurXI8EuQEjXoPtAOBOGfCpvTE+Pw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Du13cfYgntRUEf6CPjzvpsYrVx2M0KH1vQYk64J33Uo+ZMZUidwTOTkrPCALK0xEs
	 ZD/pe37ihEAT+sXGIhgga08CGd7K0wmvA0OJ6oDq0ObQCFUhgljh5MrvBlGrJbDrE6
	 jpZAK+wGlDxkETQVPb/C05WukZfzpB9DbkPCUe6LsH80Eam8lMbLLAp6VG9M99v4OZ
	 QsWAHmnJUiTK5fl2tY3+aEBWPIWfmWvquj04AkuzGMBgcl3hc2hO/c+6EKsTrJ9xX6
	 bjdcIAZEW3SKCT+FuPF1JIu6fdVUFM1j83NmLiq9fUYath9MiT5LhBe+kh7tBqCyql
	 bJx/y0/j51Lpw==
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
Subject: [PATCH v5 22/38] tpm: Allow persistent hierarchies in tpm2_create_primary()
Date: Fri, 18 Dec 2026 01:50:50 +0200
Message-ID: <20261217235106.2732079-23-jarkko@kernel.org>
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

The same H-2 template produces a different Name in each hierarchy.
Check the cached Name and save the point only for the NULL primary.

Protect other hierarchies with a salted HMAC session when available.
The response HMAC excludes the handle, so require a transient handle
before returning or flushing it.

Link: https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-3.1.8
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-cmd.c      | 55 +++++++++++++++++++++-----------
 drivers/char/tpm/tpm2-sessions.c | 15 +++++++--
 2 files changed, 49 insertions(+), 21 deletions(-)

diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index 69fe8e695185..c844dd7e1506 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -755,9 +755,9 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 EXPORT_SYMBOL_GPL(tpm2_read_public);
 
 /*
- * A mask containing the object attributes for the kernel held null primary key
- * used in HMAC encryption. For more information on specific attributes look up
- * to "8.3 TPMA_OBJECT (Object Attributes)".
+ * A mask containing the object attributes for the TCG mandated H-2 ECC P-256
+ * primary storage key template. For more information on specific attributes
+ * look up "8.3 TPMA_OBJECT (Object Attributes)".
  */
 #define TPM2_OA_NULL_KEY ( \
 	TPM2_OA_NO_DA | \
@@ -793,7 +793,9 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	int rc = -EIO;
 	u16 val, len;
 
-	if (!tpm_buf_read_u32(buf, &offset_r, &keyhandle))
+	/* The response HMAC does not cover the handle. */
+	if (!tpm_buf_read_u32(buf, &offset_r, &keyhandle) ||
+	    tpm2_handle_mso(keyhandle) != TPM2_MSO_VOLATILE)
 		return -EIO;
 
 	if (!tpm_buf_read_u32(buf, &offset_r, &param_len))
@@ -960,12 +962,14 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	}
 
 #ifdef CONFIG_TCG_TPM2_HMAC
-	if (name == chip->null_key_name) {
-		memcpy(chip->null_ec_key_x, ec_x, EC_PT_SZ);
-		memcpy(chip->null_ec_key_y, ec_y, EC_PT_SZ);
-	} else if (memcmp(chip->null_key_name, resp_name, sizeof(resp_name)) != 0) {
-		dev_err(&chip->dev, "NULL Seed name comparison failed\n");
-		goto err_inval;
+	if (hierarchy == TPM2_RH_NULL) {
+		if (name == chip->null_key_name) {
+			memcpy(chip->null_ec_key_x, ec_x, EC_PT_SZ);
+			memcpy(chip->null_ec_key_y, ec_y, EC_PT_SZ);
+		} else if (memcmp(chip->null_key_name, resp_name, sizeof(resp_name)) != 0) {
+			dev_err(&chip->dev, "NULL Seed name comparison failed\n");
+			goto err_inval;
+		}
 	}
 #endif
 
@@ -1068,22 +1072,35 @@ int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy, u32 *handle, u8 *n
 		},
 	};
 	static_assert(sizeof(body) == 40);
+	bool protect = IS_ENABLED(CONFIG_TCG_TPM2_HMAC) && hierarchy != TPM2_RH_NULL;
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	int rc;
 
+	/* The NULL primary bootstraps the salted session itself. */
+	if (protect) {
+		rc = tpm2_start_auth_session(chip);
+		if (rc)
+			return rc;
+	}
+
 	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
+	if (protect) {
+		__be32 hier_name = cpu_to_be32(hierarchy);
 
-	/* primary handle */
-	tpm_buf_append_u32(buf, hierarchy);
-	tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
-	tpm_buf_append(buf, &body, sizeof(body));
+		rc = tpm_buf_append_name(chip, hierarchy, &hier_name, sizeof(hier_name));
+		if (rc)
+			return rc;
+		tpm_buf_append_hmac_session(chip, 0, NULL, 0);
+	} else {
+		tpm_buf_append_u32(buf, hierarchy);
+		tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
+	}
 
+	tpm_buf_append(buf, &body, sizeof(body));
 	rc = tpm_transmit_cmd(chip, 0, "TPM2_CreatePrimary");
+	if (rc)
+		return rc;
 
-	if (rc == TPM2_RC_SUCCESS)
-		rc = tpm2_parse_create_primary(chip, buf, handle, hierarchy,
-					       name);
-
-	return rc;
+	return tpm2_parse_create_primary(chip, buf, handle, hierarchy, name);
 }
 EXPORT_SYMBOL_GPL(tpm2_create_primary);
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index cea0d7b1ba9b..74c3b8fcadae 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -613,7 +613,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	int i;
 
 	if (rc)
-		goto out;
+		goto out_session;
 
 	rc = -EINVAL;
 	if (WARN_ON_ONCE(auth->session >= TPM_HEADER_SIZE))
@@ -711,7 +711,18 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	}
 #endif
 
- out:
+out:
+	if (rc && auth->ordinal == cpu_to_be32(TPM2_CC_CREATE_PRIMARY)) {
+		off_t offset = TPM_HEADER_SIZE;
+		u32 handle;
+
+		if (tpm_buf_read_u32(buf, &offset, &handle) &&
+		    tpm2_handle_mso(handle) == TPM2_MSO_VOLATILE)
+			tpm2_flush_context(chip, handle);
+		tpm2_end_auth_session(chip);
+		return rc;
+	}
+out_session:
 	if ((auth->attrs & TPM2_SA_CONTINUE_SESSION) == 0) {
 		if (rc)
 			/* manually close the session if it wasn't consumed */
-- 
2.47.3


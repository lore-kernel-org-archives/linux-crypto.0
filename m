Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454964;
	b=K06ZKmCya0rG5AlqNw265bXkhuABZvhwRo84YWqNHbBxXDtpk2wX8LfQ0W+PBEhboDj8
	 XoVbd7HGoGTREbKFdnOpQ5qtddJ2ti/kKihIRTHHKaQ2IF4vCN07DEZ5/8c+2hE5gU13G
	 d5SjLkQFhnYhrmfSwy9yW9zdv437QA28jo1/mgiw7HhZNpYX8XSoFG6YfKr4I96tdnHv+
	 9mxanikYS9CCORZhfuZPnSlD+xbxWPuOAOABu4PUB+gi3JJRhqkqt2TlWjE89w9SAX4Qs
	 ui3KwqWS6a5wwXNEGqPtDVCXsEOfhEE2N5zXEtBNVQ0AUPbGGf3DXKM/EvoX8DM5HOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454964;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hnEc+DZlTpR+t6Tce07VZNnUrNosaFPh+OB0DHX1D9k=;
	b=h7bDezoGrsMTeq7jFQ8dLacM23zIsvTjZOK2F4QqjLAH8KyueTYziNamZKBAL7furnvd
	 +pxknnj8FrukpjK01HDWuROJsAtfHtFTP4rOSt98qIlTsNlI4XEbx/JrIwiYVnQr53/5p
	 yJj/H14omunllTOgF8+/nwFoFqiWt7mDs3HhQRijny+/IeJo7uWybCHoTH1VDX/CGpGyR
	 OevoRRtNpushOTrSh1Nyc2UC0cxYw7F7BgVRYKSDDXUvSDk2PwNSePy2bBbwrY+8hUN6U
	 8LPbzxixTo5Z3odnwliltT+h6Uos2UUovW2RPa3D656taYHvh6H2tLVJenrbhwzu/Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6dQ8mkE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C540C606A338;
	Wed, 16 Dec 2026 21:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6dQ8mkE
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C76091F00936;
	Wed, 16 Dec 2026 21:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454964;
	bh=hnEc+DZlTpR+t6Tce07VZNnUrNosaFPh+OB0DHX1D9k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H6dQ8mkEZo7NexrdiApydDG+rrsGovQjCM9zYD8wfeIB/AnWpjQbh5iyPgB4OgaQr
	 EeHlySVmwF5MUzqWhs8vB25syLsoSyTrGoZQSR2GHOO7fStbbjqFSL9JhccBN7kXw7
	 fTs9Hx8+aCCQCcOUEL3qYSgaLUIQgVo5eQz+hLJ2q4n+QQZ5glTuYiXiGByOwNAf6D
	 49y54dlw20tRL0hx3zyLa5780XCQ6Aw/mrkyWmyhQ0r4SQGkoPx7JiOnAIQXI9dpQw
	 syzI/ZYqw7IpEHmTIyPbamq8Q4OTVZL7Q65Cj5PKkhFPR5UJI96kjXCcM5veNa6jgB
	 sRoyMRYaQDo8A==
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
Subject: [PATCH v3 22/37] tpm: Allow persistent hierarchies in tpm2_create_primary()
Date: Wed, 16 Dec 2026 23:00:56 +0200
Message-ID: <20261216210111.2704474-23-jarkko@kernel.org>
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

The H-2 storage primary has a different name in each hierarchy even with
the same P-256 template. Limit the cached name check and point update to
TPM2_RH_NULL.

With bus protection enabled, authenticate the hierarchy name, template and
response with a salted HMAC session. Keep NULL primary creation independent
of the session it bootstraps.

Link: https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-3.1.8
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-cmd.c      | 51 +++++++++++++++++++++-----------
 drivers/char/tpm/tpm2-sessions.c | 15 ++++++++--
 2 files changed, 46 insertions(+), 20 deletions(-)

diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index a06c074dfa60..d1c4970530ff 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -778,9 +778,9 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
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
@@ -986,12 +986,14 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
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
 
@@ -1101,22 +1103,35 @@ int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy, u32 *handle, u8 *n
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
 	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
+	if (protect) {
+		__be32 hier_name = cpu_to_be32(hierarchy);
 
-	/* primary handle */
-	tpm_buf_append_u32(buf, hierarchy);
-	tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
-	tpm_buf_append(buf, (const u8 *)&body, sizeof(body));
+		rc = tpm_buf_append_name(chip, hierarchy, &hier_name, sizeof(hier_name));
+		if (rc)
+			return rc;
+		tpm_buf_append_hmac_session(chip, 0, NULL, 0);
+	} else {
+		tpm_buf_append_u32(buf, hierarchy);
+		tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
+	}
 
+	tpm_buf_append(buf, (const u8 *)&body, sizeof(body));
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
index 45a3157eb1d0..dfdfb12859ff 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -638,7 +638,7 @@ static int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *bu
 	int i;
 
 	if (rc)
-		goto out;
+		goto out_session;
 
 	rc = -EINVAL;
 	if (WARN_ON_ONCE(auth->session >= TPM_HEADER_SIZE))
@@ -736,7 +736,18 @@ static int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *bu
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


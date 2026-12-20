Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734324;
	b=5mV4BfVEoGvekmguPgBkqVzkutQOwSPoVL0uMBbm+xMLYO+Y1Wl8OEV+AIyAk2VVdcHk
	 3ZUWs394YcSmU90AsZCjNB/awLamHg89mwdd9qqIDT8/iqYwDS8679eN1PlySDA/34+2M
	 9Icg67SCt7BVbxT5OJdyYSLu80eHrsZ4snAehUbF7Mfuvp2rPp0+WrnK0998gksotmETV
	 tAfPXEk3OWVRPTA7A16tauSngsA2m5/PUa+hJHypT+3HqVbA4s6Rf7z57U0ab9HVUrGzT
	 TqBKJzNgLq5jEOW6lelnVsgYr9ym/bGdw0loUzqRktF5eyjzhMmws/dVRDkfuVAAc6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wf22quikJ6urU8bIGCKTeVJQ3BjsI/yPvgVH48z/cDE=;
	b=gi9G/5a1rb17a18YCjPWBN0Av/5parew3tEGKy0W0vnGMC19RdDLkgS2w9isMSeSiZjq
	 OeRw56V5XzGUUfgyo4WdS5mRfmUwrnvnA/T14lkA0IyIXaS2uaMXgQ3Ow4jiJDw9+zRVM
	 NQHVD918+wo8sfaZTWhQgZXbSy3oz6WUe1ae25zTiD2okVB83m55BsG1C2yQPM329+5S3
	 dJfLNV/CV4TDk6cn+TSA+LfxmuJ6jhbsGTJI5qpzF/4kO4dziXcT55NvepBU5YCJ6jSWZ
	 8mLcBagqJE2i7qF9fbvnuCu4z3D4VPwHN0BmU3eqLpfL3Gztntd3+Q2CXV65vOOqj4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgwpnc7O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E6822606A333;
	Sun, 20 Dec 2026 02:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgwpnc7O
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0FB611F000DE;
	Sun, 20 Dec 2026 02:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734323;
	bh=wf22quikJ6urU8bIGCKTeVJQ3BjsI/yPvgVH48z/cDE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fgwpnc7OHrj/P85Nn18sPrEY9++An6Zc6tO+FOjb0luRGABjHC4EQmfMz8Uv5qc6O
	 7ivk3ycyHNa9Y16PxKCgAW/QOEQgUIWDwT5hRt1pBe4L01q4zMUVOKFZ1GyCg+WO7v
	 OLSeJVXcsdNbiP2xZUVPbwTCVquMmPWggsu3OZnfELc5ZG/awpjX7vL0ayshiGgtdG
	 G/8EKyu9in09f9sdJQiBvjjm+BSVexwUlwArtpPYYC1zzFTIF/K/mDmSgK2mk7lVu0
	 Ysn85q4XVhikqqpJfYHC80K6EUucYY0GB4UeZaPdX+yUXl34W21E9szgduF2ii/DHp
	 61OMm/stjTh8w==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v2 10/25] tpm: Copy only modified data in tpm2_save_space()
Date: Sun, 20 Dec 2026 04:37:33 +0200
Message-ID: <20261220023749.2382873-11-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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

Even a single live context costs two 16 KiB buffer copies in each
direction. Load directly from the per-file buffers. After saving both
objects and sessions, copy back only the bytes written to the workspace.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm.h        |  6 +--
 drivers/char/tpm/tpm2-space.c | 95 ++++++++++++++++-------------------
 2 files changed, 47 insertions(+), 54 deletions(-)

diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 212ca2410c93..6bc996fe42ca 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -127,15 +127,15 @@ int tpm2_find_cc(struct tpm_chip *chip, u32 cc);
 int tpm2_init_space(struct tpm_space *space, unsigned int buf_size);
 void tpm2_del_space(struct tpm_chip *chip, struct tpm_space *space);
 void tpm2_flush_space(struct tpm_chip *chip);
-int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
-		       size_t cmdsiz);
+int tpm2_prepare_space(struct tpm_chip *chip, const struct tpm_space *space,
+		       u8 *cmd, size_t cmdsiz);
 int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space, void *buf,
 		      size_t *bufsiz);
 int tpm_devs_add(struct tpm_chip *chip);
 void tpm_devs_remove(struct tpm_chip *chip);
 int tpm2_save_context(struct tpm_chip *chip, u32 handle, u8 *buf,
 		      unsigned int buf_size, unsigned int *offset);
-int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
+int tpm2_load_context(struct tpm_chip *chip, const u8 *buf,
 		      unsigned int *offset, u32 *handle);
 
 void tpm_bios_log_setup(struct tpm_chip *chip);
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index a3e893e85462..d52bfc480a8a 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -55,10 +55,10 @@ void tpm2_del_space(struct tpm_chip *chip, struct tpm_space *space)
 	kfree(space->session_buf);
 }
 
-int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
+int tpm2_load_context(struct tpm_chip *chip, const u8 *buf,
 		      unsigned int *offset, u32 *handle)
 {
-	struct tpm2_context *ctx;
+	const struct tpm2_context *ctx;
 	unsigned int body_size;
 	int rc;
 
@@ -69,7 +69,7 @@ int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
 	tpm_buf_init(tbuf, TPM_BUFSIZE);
 	tpm_buf_reset(tbuf, TPM2_ST_NO_SESSIONS, TPM2_CC_CONTEXT_LOAD);
 
-	ctx = (struct tpm2_context *)&buf[*offset];
+	ctx = (const struct tpm2_context *)&buf[*offset];
 	body_size = sizeof(*ctx) + be16_to_cpu(ctx->blob_size);
 	tpm_buf_append(tbuf, &buf[*offset], body_size);
 
@@ -158,7 +158,7 @@ void tpm2_flush_space(struct tpm_chip *chip)
 	tpm2_flush_sessions(chip, space);
 }
 
-static int tpm2_load_space(struct tpm_chip *chip)
+static int tpm2_load_space(struct tpm_chip *chip, const struct tpm_space *src)
 {
 	struct tpm_space *space = &chip->work_space;
 	unsigned int offset;
@@ -175,7 +175,7 @@ static int tpm2_load_space(struct tpm_chip *chip)
 			return -EFAULT;
 		}
 
-		rc = tpm2_load_context(chip, space->context_buf, &offset,
+		rc = tpm2_load_context(chip, src->context_buf, &offset,
 				       &space->context_tbl[i]);
 		if (rc)
 			return rc;
@@ -187,8 +187,7 @@ static int tpm2_load_space(struct tpm_chip *chip)
 		if (!space->session_tbl[i])
 			continue;
 
-		rc = tpm2_load_context(chip, space->session_buf,
-				       &offset, &handle);
+		rc = tpm2_load_context(chip, src->session_buf, &offset, &handle);
 		if (rc == -ENOENT) {
 			/* load failed, just forget session */
 			space->session_tbl[i] = 0;
@@ -273,8 +272,8 @@ static int tpm_find_and_validate_cc(struct tpm_chip *chip, const void *cmd,
 	return 0;
 }
 
-int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
-		       size_t cmdsiz)
+int tpm2_prepare_space(struct tpm_chip *chip, const struct tpm_space *space,
+		       u8 *cmd, size_t cmdsiz)
 {
 	u32 attrs;
 	int rc;
@@ -286,29 +285,25 @@ int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
 	if (rc)
 		return rc;
 
-	memcpy(&chip->work_space.context_tbl, &space->context_tbl,
+	memcpy(chip->work_space.context_tbl, space->context_tbl,
 	       sizeof(space->context_tbl));
-	memcpy(&chip->work_space.session_tbl, &space->session_tbl,
+	memcpy(chip->work_space.session_tbl, space->session_tbl,
 	       sizeof(space->session_tbl));
-	memcpy(chip->work_space.context_buf, space->context_buf,
-	       space->buf_size);
-	memcpy(chip->work_space.session_buf, space->session_buf,
-	       space->buf_size);
 
-	rc = tpm2_load_space(chip);
-	if (rc) {
-		tpm2_flush_space(chip);
-		return rc;
-	}
+	rc = tpm2_load_space(chip, space);
+	if (rc)
+		goto err_flush;
 
 	rc = tpm2_map_command(chip, attrs, cmd);
-	if (rc) {
-		tpm2_flush_space(chip);
-		return rc;
-	}
+	if (rc)
+		goto err_flush;
 
 	chip->last_cc_attrs = attrs;
 	return 0;
+
+err_flush:
+	tpm2_flush_space(chip);
+	return rc;
 }
 
 static bool tpm2_add_session(struct tpm_chip *chip, u32 handle)
@@ -456,20 +451,21 @@ static int tpm2_map_response_body(struct tpm_chip *chip, u8 *rsp, size_t len)
 	return 0;
 }
 
-static int tpm2_save_space(struct tpm_chip *chip)
+static int tpm2_save_space(struct tpm_chip *chip, struct tpm_space *dst)
 {
 	struct tpm_space *space = &chip->work_space;
-	unsigned int offset;
+	unsigned int context_size = 0;
+	unsigned int session_size = 0;
 	int i;
 	int rc;
 
-	for (i = 0, offset = 0; i < ARRAY_SIZE(space->context_tbl); i++) {
+	for (i = 0; i < ARRAY_SIZE(space->context_tbl); i++) {
 		if (!(space->context_tbl[i] && ~space->context_tbl[i]))
 			continue;
 
 		rc = tpm2_save_context(chip, space->context_tbl[i],
 				       space->context_buf, space->buf_size,
-				       &offset);
+				       &context_size);
 		if (rc == -ENOENT) {
 			space->context_tbl[i] = 0;
 			continue;
@@ -480,13 +476,13 @@ static int tpm2_save_space(struct tpm_chip *chip)
 		space->context_tbl[i] = ~0;
 	}
 
-	for (i = 0, offset = 0; i < ARRAY_SIZE(space->session_tbl); i++) {
+	for (i = 0; i < ARRAY_SIZE(space->session_tbl); i++) {
 		if (!space->session_tbl[i])
 			continue;
 
 		rc = tpm2_save_context(chip, space->session_tbl[i],
 				       space->session_buf, space->buf_size,
-				       &offset);
+				       &session_size);
 		if (rc == -ENOENT) {
 			/* handle error saving session, just forget it */
 			space->session_tbl[i] = 0;
@@ -496,49 +492,46 @@ static int tpm2_save_space(struct tpm_chip *chip)
 		}
 	}
 
+	if (context_size)
+		memcpy(dst->context_buf, space->context_buf, context_size);
+	if (session_size)
+		memcpy(dst->session_buf, space->session_buf, session_size);
+
 	return 0;
 }
 
 int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
 		      void *buf, size_t *bufsiz)
 {
-	struct tpm_header *header = buf;
+	const struct tpm_header *header = buf;
 	int rc;
 
 	if (!space)
 		return 0;
 
 	rc = tpm2_map_response_header(chip, buf);
-	if (rc) {
-		tpm2_flush_space(chip);
-		goto out;
-	}
+	if (rc)
+		goto err_flush;
 
 	rc = tpm2_map_response_body(chip, buf, *bufsiz);
-	if (rc) {
-		tpm2_flush_space(chip);
-		goto out;
-	}
+	if (rc)
+		goto err_flush;
 
-	rc = tpm2_save_space(chip);
-	if (rc) {
-		tpm2_flush_space(chip);
-		goto out;
-	}
+	rc = tpm2_save_space(chip, space);
+	if (rc)
+		goto err_flush;
 
 	*bufsiz = be32_to_cpu(header->length);
 
-	memcpy(&space->context_tbl, &chip->work_space.context_tbl,
+	memcpy(space->context_tbl, chip->work_space.context_tbl,
 	       sizeof(space->context_tbl));
-	memcpy(&space->session_tbl, &chip->work_space.session_tbl,
+	memcpy(space->session_tbl, chip->work_space.session_tbl,
 	       sizeof(space->session_tbl));
-	memcpy(space->context_buf, chip->work_space.context_buf,
-	       space->buf_size);
-	memcpy(space->session_buf, chip->work_space.session_buf,
-	       space->buf_size);
 
 	return 0;
-out:
+
+err_flush:
+	tpm2_flush_space(chip);
 	dev_err(&chip->dev, "%s: error %d\n", __func__, rc);
 	return rc;
 }
-- 
2.47.3


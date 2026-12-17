Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551576;
	b=X5+CbK+J1KAs2NXfk+aD9LslT/ga+dkBlAvOydGzTvRsSVOKYRs79hoDv8k2xm5mMGsK
	 BeoSdL308MIeohZ9weCKYhcqkOPlak1mDIH2UqlfToCM517ZzU0SiSXVBRX7iiFGpS3Bg
	 l5rbxz8Wo3/rOXpVr7jESFFkQe8UuQPEjNDqUyFUk9/Cx4kCUTZf8cOXU+qXyEQX5wNA9
	 5bn0U/q6PGfEQNybc81J2JYkTeec+U41y/PpW+aROtd0A70BLG9zu52o6w4PE0mQWeq7h
	 ijKmXShbv3iqxrOWefzF67pE37JtSDVCPxvfDUSkV32m6otK2VAVMUm2/XwQ355aGJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551576;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZUetJgwJuhUNqMzXQcBdytxZznTIxYhvvqUffzvS4/E=;
	b=Wffz/282inYM467B2BA4wKrmhiaxKy4+CGT0gBB4E3Sjq/ZEU+2EV/5yXdqMi9i2CCef
	 Y2+w67N+QvNdNfGe3LvpsvUGm39Vp2ebEQVby0/JpRpizzuSwUkNNo3OjLHc3lJN9haLi
	 faLg/Bdovys+wKvwn1YMEqxDeUmnmHBYuWFen+shT3kbGlnkx6RpZsfxCVSRcKuEU6Mtt
	 UEjmjxhQxuNZxikhU7MH3CnXieugbDA+lFfVwQW1DFUK43dIYYNdP4drHNyvuOZZR1Tf4
	 +SoNxnuY2JcJum8NDfGMy248aiOOE2rcp/Lc8QNxWTzkwbEUFmknM/8jH7MfuzsLzCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpfZTDt5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 912BE606A323;
	Thu, 17 Dec 2026 23:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpfZTDt5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3612C1F000DA;
	Thu, 17 Dec 2026 23:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551576;
	bh=ZUetJgwJuhUNqMzXQcBdytxZznTIxYhvvqUffzvS4/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lpfZTDt5tNQyPmE8CVmOmFj1cyD19FAupIzlLIn2tk0bXfBuKI0MSAm8Vm5f9El5U
	 d1PBQGXbRl3uBP0IKMKsiebb3Kp5AoRK6qqTwiv46b+/xrFKG1gfNOmmWPtHiWmITs
	 Whmq3AbM9kmxWoxvRJdFy6hzxHF/iHfu4Bi6Q8MrkF0nxbwzLfx478+Ht0QyxYx8VZ
	 oy2ngzYFEvCubz7PsEo5X4KldsqWWK0p6UCGTDT6SAp8+vNaU+TyGlcmXiJEK3q6kZ
	 hv788cBocOTQ7WV6bQlv8BYm2RPoqoYaqNQXgU1h/yqCrP4zlY2y6xJzaDEeSjLQsw
	 EGC23lgMRBnew==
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
Subject: [PATCH v5 26/38] tpm2-sessions: Select the bus protection hierarchy and hash at boot
Date: Fri, 18 Dec 2026 01:50:54 +0200
Message-ID: <20261217235106.2732079-27-jarkko@kernel.org>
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

Bus protection always uses a SHA-256 primary in the NULL hierarchy.
Make it opt-in and select the salting primary and HMAC hash at boot:

  tpm.integrity_hierarchy=owner tpm.integrity_hash=sha384

Default to off and SHA-256. Check the returned public area against the
requested template and require the same Name on recovery. Export the
Name as integrity_name and retain null_name for the NULL hierarchy.
Keep H-2 storage parents independent of these settings.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 Documentation/ABI/stable/sysfs-class-tpm      |  13 +
 .../admin-guide/kernel-parameters.txt         |  15 +
 Documentation/security/tpm/tpm-security.rst   |  79 ++--
 drivers/char/tpm/Kconfig                      |  10 +-
 drivers/char/tpm/tpm-chip.c                   |   1 +
 drivers/char/tpm/tpm-sysfs.c                  |  34 +-
 drivers/char/tpm/tpm.h                        |  11 +
 drivers/char/tpm/tpm2-cmd.c                   | 437 ++++++------------
 drivers/char/tpm/tpm2-sessions.c              | 234 ++++------
 include/linux/tpm.h                           |  16 +-
 include/linux/tpm_command.h                   |   7 +-
 security/keys/trusted-keys/trusted_tpm2.c     |   6 +-
 12 files changed, 365 insertions(+), 498 deletions(-)

diff --git a/Documentation/ABI/stable/sysfs-class-tpm b/Documentation/ABI/stable/sysfs-class-tpm
index 411d5895bed4..17cf7a09863a 100644
--- a/Documentation/ABI/stable/sysfs-class-tpm
+++ b/Documentation/ABI/stable/sysfs-class-tpm
@@ -208,3 +208,16 @@ Description:	produces output in compact hex representation for PCR
 
 		  cat /sys/class/tpm/tpm0/pcr-sha256/7
 		  2ED93F199692DC6788EFA6A1FE74514AB9760B2A6CEEAEF6C808C13E4ABB0D42
+
+What:		/sys/class/tpm/tpmX/integrity_name
+Date:		December 2026
+Contact:	linux-integrity@vger.kernel.org
+Description:	Read-only Name of the primary used to salt kernel TPM 2.0
+		sessions. The value is the big-endian two-byte algorithm ID
+		followed by the digest of the TPMT_PUBLIC, encoded as lowercase
+		hexadecimal and terminated by a newline. Only present when
+		bus protection is enabled with tpm.integrity_hierarchy.
+
+What:		/sys/class/tpm/tpmX/null_name
+Contact:	linux-integrity@vger.kernel.org
+Description:	Alias of integrity_name for the NULL hierarchy only.
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 1653b0424cce..2ea6ec42ef0e 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -7833,6 +7833,21 @@ Kernel parameters
 			causing a major performance hit, and the space where
 			machines are deployed is by other means guarded.
 
+	tpm.integrity_hash= [HW,TPM]
+			With CONFIG_TCG_TPM2_HMAC, select the Name algorithm
+			of the salting primary and the HMAC session hash.
+			Format: sha1 | sha256 (default) | sha384 | sha512
+			This does not enable bus protection by itself.
+
+	tpm.integrity_hierarchy= [HW,TPM]
+			With CONFIG_TCG_TPM2_HMAC, select the hierarchy for
+			the primary used to salt kernel TPM sessions.
+			Format: off (default) | null | owner | endorsement |
+			        platform
+			Use null for the previous bus protection behavior.
+			Other hierarchies require empty authorization and
+			do not detect a TPM reset through a change of seed.
+			Failure to create the primary fails TPM initialization.
 	tpm_crb_ffa.busy_timeout_ms= [ARM64,TPM]
 			Maximum time in milliseconds to retry sending a message
 			to the TPM service before giving up. This parameter controls
diff --git a/Documentation/security/tpm/tpm-security.rst b/Documentation/security/tpm/tpm-security.rst
index 4f633f251033..31f5cab1ffd3 100644
--- a/Documentation/security/tpm/tpm-security.rst
+++ b/Documentation/security/tpm/tpm-security.rst
@@ -76,37 +76,29 @@ encryption to prevent the loss of secret information.
 Establishing Initial Trust with the TPM
 ---------------------------------------
 
-In order to provide security from the beginning, an initial shared or
-asymmetric secret must be established which must also be unknown to
-the attacker.  The most obvious avenues for this are the endorsement
-and storage seeds, which can be used to derive asymmetric keys.
-However, using these keys is difficult because the only way to pass
-them into the kernel would be on the command line, which requires
-extensive support in the boot system, and there's no guarantee that
-either hierarchy would not have some type of authorization.
-
-The mechanism chosen for the Linux Kernel is to derive the primary
-elliptic curve key from the null seed using the standard storage seed
-parameters.  The null seed has two advantages: firstly the hierarchy
-physically cannot have an authorization, so we are always able to use
-it and secondly, the null seed changes across TPM resets, meaning if
-we establish trust on the null seed at start of day, all sessions
-salted with the derived key will fail if the TPM is reset and the seed
-changes.
-
-Obviously using the null seed without any other prior shared secrets,
-we have to create and read the initial public key which could, of
-course, be intercepted and substituted by the bus interposer.
-However, the TPM has a key certification mechanism (using the EK
-endorsement certificate, creating an attestation identity key and
-certifying the null seed primary with that key) which is too complex
-to run within the kernel, so we keep a copy of the null primary key
-name, which is what is exported via sysfs so user-space can run the
-full certification when it boots.  The definitive guarantee here is
-that if the null primary key certifies correctly, you know all your
-TPM transactions since start of day were secure and if it doesn't, you
-know there's an interposer on your system (and that any secret used
-during boot may have been leaked).
+With ``CONFIG_TCG_TPM2_HMAC=y``, bus protection is off by default. To
+restore the previous behavior, boot with ``tpm.integrity_hierarchy=null``.
+The kernel derives a P-256 salting primary from the NULL seed. This
+hierarchy cannot have an authorization and its seed changes on TPM reset.
+A reset therefore invalidates the saved primary and changes its Name.
+
+The other choices are ``owner``, ``endorsement`` and ``platform``. These
+hierarchies retain their seeds across a reset, so the kernel cannot use a
+change of Name to detect a reset. Select one only if it is enabled and
+has empty authorization. A failed authorization can count towards TPM
+lockout. If the primary cannot be created, TPM initialization fails rather
+than falling back to another hierarchy or disabling protection.
+
+The primary uses the H-2 storage template with its Name algorithm set by
+``tpm.integrity_hash`` (``sha256`` by default). This also selects the hash
+for deriving the salt and for HMAC sessions. It does not change the
+storage parent of a trusted key.
+
+The initial TPM2_CreatePrimary is not protected. An interposer could
+substitute a different public key. Userspace can certify the primary and
+compare its Name with ``/sys/class/tpm/tpm0/integrity_name``. For the
+NULL hierarchy, ``null_name`` exposes the same value. Neither file is
+present when protection is off.
 
 Stacking Trust
 --------------
@@ -133,28 +125,25 @@ used to check the integrity of requests and responses and decrypt and
 encrypt flags may be used to shield parameters and responses.  The
 HMAC and encryption keys are usually derived from the shared
 authorization secret, but for a lot of kernel operations that is well
-known (and usually empty).  Thus, every HMAC session used by the
-kernel must be created using the null primary key as the salt key
-which thus provides a cryptographic input into the session key
-derivation.  Thus, the kernel creates the null primary key once (as a
-volatile TPM handle) and keeps it around in a saved context stored in
-tpm_chip for every in-kernel use of the TPM.  Currently, because of a
-lack of de-gapping in the in-kernel resource manager, the session must
-be created and destroyed for each operation, but, in future, a single
-session may also be reused for the in-kernel HMAC, encryption and
-decryption sessions.
+known (and usually empty). When bus protection is enabled, the kernel
+uses the selected primary to salt sessions. It saves the primary's context
+and loads it when starting a session. If the context has lost integrity,
+the kernel recreates the primary and checks its Name against the one
+recorded at initialization before using it again.
 
 Protection Types
 ----------------
 
-For every in-kernel operation we use null primary salted HMAC to
-protect the integrity.  Additionally, we use parameter encryption to
-protect key sealing and parameter decryption to protect key unsealing
-and random number generation.
+When enabled, salted HMAC sessions protect PCR extensions unless
+``tpm.disable_pcr_integrity=1`` is set. Parameter encryption protects the
+input to key sealing and the output of key unsealing and random number
+generation.
 
 Null Primary Key Certification in Userspace
 ===========================================
 
+This example assumes ``tpm.integrity_hierarchy=null`` and the default
+SHA-256 Name algorithm.
 Every TPM comes shipped with a couple of X.509 certificates for the
 primary endorsement key.  This document assumes that the Elliptic
 Curve version of the certificate exists at 01C00002, but will work
diff --git a/drivers/char/tpm/Kconfig b/drivers/char/tpm/Kconfig
index 66e7910edd55..8d5843bc92f9 100644
--- a/drivers/char/tpm/Kconfig
+++ b/drivers/char/tpm/Kconfig
@@ -35,12 +35,10 @@ config TCG_TPM2_HMAC
 	select CRYPTO_ECDH
 	select CRYPTO_LIB_AESCFB
 	help
-	  Setting this causes us to deploy a scheme which uses request
-	  and response HMACs in addition to encryption for
-	  communicating with the TPM to prevent or detect bus snooping
-	  and interposer attacks (see tpm-security.rst).  Saying Y
-	  here adds some encryption overhead to all kernel to TPM
-	  transactions.
+	  Build support for HMAC authentication and parameter encryption
+	  on the TPM bus. Protection is off by default. To enable it, set
+	  tpm.integrity_hierarchy=null, owner, endorsement or platform.
+	  See Documentation/security/tpm/tpm-security.rst.
 
 config HW_RANDOM_TPM
 	bool "TPM HW Random Number Generator support"
diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index c3d93c521076..ab0ada8f5d2e 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -225,6 +225,7 @@ static void tpm_dev_release(struct device *dev)
 	kfree(chip->work_space.context_buf);
 	kfree(chip->work_space.session_buf);
 	kfree_sensitive(chip->auth);
+	kfree(chip->salt_key);
 	kfree(chip);
 }
 
diff --git a/drivers/char/tpm/tpm-sysfs.c b/drivers/char/tpm/tpm-sysfs.c
index 1ca8151db2c3..1418906b1e58 100644
--- a/drivers/char/tpm/tpm-sysfs.c
+++ b/drivers/char/tpm/tpm-sysfs.c
@@ -301,18 +301,32 @@ static ssize_t tpm_version_major_show(struct device *dev,
 static DEVICE_ATTR_RO(tpm_version_major);
 
 #ifdef CONFIG_TCG_TPM2_HMAC
-static ssize_t null_name_show(struct device *dev, struct device_attribute *attr,
-			      char *buf)
+static ssize_t integrity_name_show(struct device *dev, struct device_attribute *attr,
+				   char *buf)
 {
-	struct tpm_chip *chip = to_tpm_chip(dev);
-	int size = TPM2_NULL_NAME_SIZE;
+	const struct tpm2_salt_key *key = to_tpm_chip(dev)->salt_key;
 
-	bin2hex(buf, chip->null_key_name, size);
-	size *= 2;
-	buf[size++] = '\n';
-	return size;
+	*bin2hex(buf, key->name, key->name_size) = '\n';
+	return 2 * key->name_size + 1;
+}
+static DEVICE_ATTR_RO(integrity_name);
+
+static ssize_t null_name_show(struct device *dev, struct device_attribute *attr, char *buf)
+{
+	return integrity_name_show(dev, attr, buf);
 }
 static DEVICE_ATTR_RO(null_name);
+
+static umode_t tpm2_attr_is_visible(struct kobject *kobj, struct attribute *attr, int n)
+{
+	const struct tpm2_salt_key *key = to_tpm_chip(kobj_to_dev(kobj))->salt_key;
+
+	if (attr == &dev_attr_null_name.attr && (!key || key->hierarchy != TPM2_RH_NULL))
+		return 0;
+	if (attr == &dev_attr_integrity_name.attr && !key)
+		return 0;
+	return attr->mode;
+}
 #endif
 
 static struct attribute *tpm1_dev_attrs[] = {
@@ -333,6 +347,7 @@ static struct attribute *tpm1_dev_attrs[] = {
 static struct attribute *tpm2_dev_attrs[] = {
 	&dev_attr_tpm_version_major.attr,
 #ifdef CONFIG_TCG_TPM2_HMAC
+	&dev_attr_integrity_name.attr,
 	&dev_attr_null_name.attr,
 #endif
 	NULL
@@ -344,6 +359,9 @@ static const struct attribute_group tpm1_dev_group = {
 
 static const struct attribute_group tpm2_dev_group = {
 	.attrs = tpm2_dev_attrs,
+#ifdef CONFIG_TCG_TPM2_HMAC
+	.is_visible = tpm2_attr_is_visible,
+#endif
 };
 
 struct tpm_pcr_attr {
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 99fd6ffc7478..9903f028f540 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -192,7 +192,18 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf);
 int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 				int rc);
 
+struct tpm2_salt_key {
+	u32 hierarchy;
+	u16 hash_alg;
+	u16 name_size;
+	u8 name[TPM2_MAX_NAME_SIZE];
+	u8 x[EC_PT_SZ];
+	u8 y[EC_PT_SZ];
+	u8 context[TPM2_MAX_CONTEXT_SIZE];
+};
+
 #ifdef CONFIG_TCG_TPM2_HMAC
+int tpm2_create_salt_key(struct tpm_chip *chip, struct tpm2_salt_key *key, u32 *handle);
 int tpm2_sessions_init(struct tpm_chip *chip);
 #else
 static inline int tpm2_sessions_init(struct tpm_chip *chip)
diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index 371e7594c58c..436b0b74cba5 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -749,222 +749,181 @@ EXPORT_SYMBOL_GPL(tpm2_read_public);
  * primary storage key template. For more information on specific attributes
  * look up "8.3 TPMA_OBJECT (Object Attributes)".
  */
-#define TPM2_OA_NULL_KEY ( \
-	TPM2_OA_NO_DA | \
-	TPM2_OA_FIXED_TPM | \
-	TPM2_OA_FIXED_PARENT | \
-	TPM2_OA_SENSITIVE_DATA_ORIGIN |	\
-	TPM2_OA_USER_WITH_AUTH | \
-	TPM2_OA_DECRYPT | \
-	TPM2_OA_RESTRICTED)
-
-/**
- * tpm2_parse_create_primary() - parse the data returned from TPM_CC_CREATE_PRIMARY
- *
- * @chip:	The TPM the primary was created under
- * @buf:	The response buffer from the chip
- * @handle:	pointer to be filled in with the return handle of the primary
- * @hierarchy:	The hierarchy the primary was created for
- * @name:	pointer to be filled in with the primary key name
- *
- * Return: 0 on success or a negative error code.
- */
-static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
-				     u32 *handle, u32 hierarchy, u8 *name)
-{
-	struct tpm_header *head = (struct tpm_header *)buf->data;
-	off_t offset_r = TPM_HEADER_SIZE, offset_t;
-	u32 total_len = be32_to_cpu(head->length);
-	u8 resp_name[TPM2_NULL_NAME_SIZE];
-	u32 val32, param_len, keyhandle;
-#ifdef CONFIG_TCG_TPM2_HMAC
-	const u8 *ec_x, *ec_y;
-#endif
-	int rc = -EIO;
-	u16 val, len;
-
-	/* The response HMAC does not cover the handle. */
-	if (!tpm_buf_read_u32(buf, &offset_r, &keyhandle) ||
-	    tpm2_handle_mso(keyhandle) != TPM2_MSO_VOLATILE)
-		return -EIO;
-
-	if (!tpm_buf_read_u32(buf, &offset_r, &param_len))
-		goto err;
-	if (total_len < TPM_HEADER_SIZE + 8 ||
-	    param_len > total_len - TPM_HEADER_SIZE - 8)
-		goto err_inval;
-
-	/*
-	 * param_len doesn't include the header, but all the other
-	 * lengths and offsets do, so add it to parm len to make
-	 * the comparisons easier
-	 */
-	param_len += TPM_HEADER_SIZE;
-
-	if (!tpm_buf_read_u16(buf, &offset_r, &len))
-		goto err;
-	offset_t = offset_r;
-	offset_r += len;
-	if (offset_r > param_len || offset_r > tpm_buf_length(buf))
-		goto err_inval;
-
-	/*
-	 * Now we have the public area, compute the name of the object.
-	 */
-	put_unaligned_be16(TCG_ALG_SHA256, resp_name);
-	sha256(&buf->data[offset_t], len, resp_name + 2);
-
-	/* validate the public key */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-
-	/* key type (must be what we asked for) */
-	if (val != TCG_ALG_ECC)
-		goto err_inval;
-
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-
-	/* name algorithm */
-	if (val != TCG_ALG_SHA256)
-		goto err_inval;
-
-	if (!tpm_buf_read_u32(buf, &offset_t, &val32))
-		goto err;
-
-	/* object properties */
-	if (val32 != TPM2_OA_NULL_KEY)
-		goto err_inval;
+#define TPM2_OA_PRIMARY (TPM2_OA_NO_DA | TPM2_OA_FIXED_TPM | TPM2_OA_FIXED_PARENT | \
+			 TPM2_OA_SENSITIVE_DATA_ORIGIN | TPM2_OA_USER_WITH_AUTH | \
+			 TPM2_OA_DECRYPT | TPM2_OA_RESTRICTED)
+
+/* CreatePrimary fills in the unique point but must preserve these fields. */
+struct tpm2_primary_template {
+	__be16 object_type;
+	__be16 name_alg;
+	__be32 object_attributes;
+	__be16 auth_policy_size;
+	__be16 symmetric_alg;
+	__be16 key_bits;
+	__be16 mode;
+	__be16 scheme;
+	__be16 curve_id;
+	__be16 kdf;
+} __packed;
 
-	/* auth policy (empty) */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != 0)
-		goto err_inval;
+struct tpm2_primary_public {
+	struct tpm2_primary_template template;
+	__be16 x_size;
+	u8 x[EC_PT_SZ];
+	__be16 y_size;
+	u8 y[EC_PT_SZ];
+} __packed;
 
-	/* symmetric key parameters */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != TCG_ALG_AES)
-		goto err_inval;
+static int __tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy, u32 *handle,
+				 u8 *name, struct tpm2_salt_key *key)
+{
+	/* Only the salting primary may override the H-2 Name algorithm. */
+	u16 alg = key ? key->hash_alg : TCG_ALG_SHA256;
+	const struct {
+		struct {
+			__be16 size;
+			struct {
+				__be16 user_auth_size;
+				__be16 data_size;
+			} __packed sensitive;
+		} __packed in_sensitive;
+		struct {
+			__be16 size;
+			struct {
+				struct tpm2_primary_template template;
+				__be16 x_size;
+				__be16 y_size;
+			} __packed public_area;
+		} __packed in_public;
+		__be16 outside_info_size;
+		__be32 creation_pcr_count;
+	} __packed body = {
+		.in_sensitive.size = cpu_to_be16(sizeof(body.in_sensitive.sensitive)),
+		.in_public.size = cpu_to_be16(sizeof(body.in_public.public_area)),
+		.in_public.public_area.template = {
+			.object_type = cpu_to_be16(TCG_ALG_ECC),
+			.name_alg = cpu_to_be16(alg),
+			.object_attributes = cpu_to_be32(TPM2_OA_PRIMARY),
+			.symmetric_alg = cpu_to_be16(TCG_ALG_AES),
+			.key_bits = cpu_to_be16(AES_KEYSIZE_128 * BITS_PER_BYTE),
+			.mode = cpu_to_be16(TCG_ALG_CFB),
+			.scheme = cpu_to_be16(TCG_ALG_NULL),
+			.curve_id = cpu_to_be16(TPM2_ECC_NIST_P256),
+			.kdf = cpu_to_be16(TCG_ALG_NULL),
+		},
+	};
+	static_assert(sizeof(body) == 40);
+	bool protect = !key && tpm2_integrity_enabled(chip);
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	unsigned int digest_size = tcg_hash_digestsize(alg);
+	const struct tpm2_primary_public *pub;
+	off_t offset = TPM_HEADER_SIZE, end;
+	u8 resp_name[TPM2_MAX_NAME_SIZE];
+	u32 param_len, keyhandle, ticket_hierarchy;
+	union tcg_hash_ctx ctx;
+	u16 tag, len;
+	int rc;
 
-	/* symmetric key length */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != AES_KEYSIZE_128 * BITS_PER_BYTE)
-		goto err_inval;
+	/* The salting primary cannot protect its own creation or recovery. */
+	if (protect) {
+		rc = tpm2_start_auth_session(chip);
+		if (rc)
+			return rc;
+	}
 
-	/* symmetric encryption scheme */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != TCG_ALG_CFB)
-		goto err_inval;
+	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
+	if (protect) {
+		__be32 hier_name = cpu_to_be32(hierarchy);
 
-	/* signing scheme */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != TCG_ALG_NULL)
-		goto err_inval;
+		rc = tpm_buf_append_name(chip, hierarchy, &hier_name, sizeof(hier_name));
+		if (rc)
+			return rc;
+		tpm_buf_append_hmac_session(chip, 0, NULL, 0);
+	} else {
+		tpm_buf_append_u32(buf, hierarchy);
+		tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
+	}
 
-	/* ECC Curve */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != TPM2_ECC_NIST_P256)
-		goto err_inval;
+	tpm_buf_append(buf, &body, sizeof(body));
+	rc = tpm_transmit_cmd(chip, 0, "TPM2_CreatePrimary");
+	if (rc)
+		return rc;
 
-	/* KDF Scheme */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != TCG_ALG_NULL)
-		goto err_inval;
+	/* The response HMAC does not cover the handle. */
+	if (!tpm_buf_read_u32(buf, &offset, &keyhandle) ||
+	    tpm2_handle_mso(keyhandle) != TPM2_MSO_VOLATILE)
+		return -EIO;
 
-	/* extract public key (x and y points) */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+	rc = -EIO;
+	if (!tpm_buf_read_u32(buf, &offset, &param_len))
 		goto err;
-	if (val != EC_PT_SZ || offset_t + val > offset_r)
+	if (param_len > buf->length - offset)
 		goto err_inval;
-#ifdef CONFIG_TCG_TPM2_HMAC
-	ec_x = &buf->data[offset_t];
-#endif
-	offset_t += val;
+	end = offset + param_len;
 
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+	if (!tpm_buf_read_u16(buf, &offset, &len))
 		goto err;
-	if (val != EC_PT_SZ || offset_t + val > offset_r)
+	if (len != sizeof(*pub) || offset + len > end)
 		goto err_inval;
-#ifdef CONFIG_TCG_TPM2_HMAC
-	ec_y = &buf->data[offset_t];
-#endif
-	offset_t += val;
-
-	/* should have exactly consumed the TPM2B public structure */
-	if (offset_t != offset_r)
+	pub = (const struct tpm2_primary_public *)&buf->data[offset];
+	if (memcmp(&pub->template, &body.in_public.public_area.template,
+		   sizeof(pub->template)) ||
+	    be16_to_cpu(pub->x_size) != sizeof(pub->x) ||
+	    be16_to_cpu(pub->y_size) != sizeof(pub->y))
 		goto err_inval;
+	offset += len;
 
-	/* creation data (skip) */
-	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+	/* Skip the creation data and its digest. */
+	if (!tpm_buf_read_u16(buf, &offset, &len))
 		goto err;
-	offset_r += len;
-	if (offset_r > param_len)
+	offset += len;
+	if (offset > end)
 		goto err_inval;
-
-	/* creation digest (must be sha256) */
-	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+	if (!tpm_buf_read_u16(buf, &offset, &len))
 		goto err;
-	offset_r += len;
-	if (len != SHA256_DIGEST_SIZE || offset_r > param_len)
+	offset += len;
+	if (len != digest_size || offset > end)
 		goto err_inval;
 
-	/* TPMT_TK_CREATION follows */
-	/* tag, must be TPM_ST_CREATION (0x8021) */
-	if (!tpm_buf_read_u16(buf, &offset_r, &val))
+	/* The TPM chooses the creation ticket's HMAC algorithm. */
+	if (!tpm_buf_read_u16(buf, &offset, &tag) ||
+	    !tpm_buf_read_u32(buf, &offset, &ticket_hierarchy) ||
+	    !tpm_buf_read_u16(buf, &offset, &len))
 		goto err;
-	if (val != TPM2_ST_CREATION || offset_r > param_len)
+	offset += len;
+	if (tag != TPM2_ST_CREATION || ticket_hierarchy != hierarchy || offset > end)
 		goto err_inval;
 
-	/* hierarchy */
-	if (!tpm_buf_read_u32(buf, &offset_r, &val32))
+	if (!tpm_buf_read_u16(buf, &offset, &len))
 		goto err;
-	if (val32 != hierarchy || offset_r > param_len)
+	if (offset + len != end || len != sizeof(alg) + digest_size)
 		goto err_inval;
 
-	/* the ticket digest HMAC (might not be sha256) */
-	if (!tpm_buf_read_u16(buf, &offset_r, &len))
-		goto err;
-	offset_r += len;
-	if (offset_r > param_len)
-		goto err_inval;
-
-	/*
-	 * finally we have the name, which is a sha256 digest plus a 2
-	 * byte algorithm type
-	 */
-	if (!tpm_buf_read_u16(buf, &offset_r, &len))
-		goto err;
-	if (offset_r + len != param_len + 8 || len != sizeof(resp_name))
-		goto err_inval;
-	if (offset_r + len > tpm_buf_length(buf))
-		goto err;
+	/* Compute the Name over the entire TPMT_PUBLIC, including the point. */
+	put_unaligned_be16(alg, resp_name);
+	tcg_hash_init(alg, &ctx);
+	tcg_hash_update(alg, &ctx, pub, sizeof(*pub));
+	tcg_hash_final(alg, &ctx, resp_name + sizeof(alg));
 
-	if (memcmp(resp_name, &buf->data[offset_r], sizeof(resp_name)) != 0) {
+	if (memcmp(resp_name, &buf->data[offset], len)) {
 		dev_err(&chip->dev, "primary key name comparison failed\n");
 		goto err_inval;
 	}
 
-#ifdef CONFIG_TCG_TPM2_HMAC
-	if (hierarchy == TPM2_RH_NULL) {
-		if (name == chip->null_key_name) {
-			memcpy(chip->null_ec_key_x, ec_x, EC_PT_SZ);
-			memcpy(chip->null_ec_key_y, ec_y, EC_PT_SZ);
-		} else if (memcmp(chip->null_key_name, resp_name, sizeof(resp_name)) != 0) {
-			dev_err(&chip->dev, "NULL Seed name comparison failed\n");
-			goto err_inval;
-		}
+	if (key && !key->name_size) {
+		memcpy(key->x, pub->x, sizeof(pub->x));
+		memcpy(key->y, pub->y, sizeof(pub->y));
+		memcpy(key->name, resp_name, len);
+		key->name_size = len;
+	} else if (key && memcmp(key->name, resp_name, len)) {
+		dev_err(&chip->dev, "salting primary Name changed\n");
+		rc = -EKEYREJECTED;
+		goto err;
 	}
-#endif
 
 	if (name)
-		memcpy(name, resp_name, sizeof(resp_name));
+		memcpy(name, resp_name, len);
 
 	if (handle)
 		*handle = keyhandle;
@@ -980,117 +939,29 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	return rc;
 }
 
+#ifdef CONFIG_TCG_TPM2_HMAC
+int tpm2_create_salt_key(struct tpm_chip *chip, struct tpm2_salt_key *key, u32 *handle)
+{
+	return __tpm2_create_primary(chip, key->hierarchy, handle, NULL, key);
+}
+#endif
+
 /**
- * tpm2_create_primary() - create a primary key using a fixed P-256 template
- *
- * @chip:      the TPM chip to create under
- * @hierarchy: The hierarchy handle to create under
- * @handle:    Optional output for the transient handle
- * @name:      Optional output buffer of at least %TPM2_NULL_NAME_SIZE bytes
+ * tpm2_create_primary() - Create an H-2 P-256 storage primary
+ * @chip: TPM chip to use
+ * @hierarchy: Hierarchy handle to create under
+ * @handle: Optional output for the transient handle
+ * @name: Optional output buffer of at least %TPM2_H2_NAME_SIZE bytes
  *
  * The caller must flush the returned handle with tpm2_flush_context().
  * If @handle is NULL the handle is flushed internally.
  *
  * Context: Sleepable context with chip operations held via tpm_try_get_ops().
  *
- * For platforms that might not have a persistent primary, this can be
- * used to create one quickly on the fly (it uses Elliptic Curve not
- * RSA, so even slow TPMs can create one fast).  The template uses the
- * TCG mandated H one for non-endorsement ECC primaries, i.e. P-256
- * elliptic curve (the only current one all TPM2s are required to
- * have) a sha256 name hash and no policy.
- *
  * Return: 0 on success, a positive TPM response code or a negative error code.
  */
 int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy, u32 *handle, u8 *name)
 {
-	/*
-	 * User space must be able to recreate and certify the NULL primary.
-	 * Follow TCG TPM v2.0 Provisioning Guidance for the SRK ECC key H
-	 * template (H has zero size unique points).
-	 */
-	static const struct {
-		struct {
-			__be16 size;
-			struct {
-				__be16 user_auth_size;
-				__be16 data_size;
-			} __packed sensitive;
-		} __packed in_sensitive;
-		struct {
-			__be16 size;
-			struct {
-				__be16 object_type;
-				__be16 name_alg;
-				__be32 object_attributes;
-				__be16 auth_policy_size;
-				struct {
-					struct {
-						__be16 algorithm;
-						__be16 key_bits;
-						__be16 mode;
-					} __packed symmetric;
-					__be16 scheme;
-					__be16 curve_id;
-					__be16 kdf;
-				} __packed parameters;
-				struct {
-					__be16 x_size;
-					__be16 y_size;
-				} __packed unique;
-			} __packed public_area;
-		} __packed in_public;
-		__be16 outside_info_size;
-		__be32 creation_pcr_count;
-	} __packed body = {
-		.in_sensitive.size = cpu_to_be16(sizeof(body.in_sensitive.sensitive)),
-		.in_public.size = cpu_to_be16(sizeof(body.in_public.public_area)),
-		.in_public.public_area = {
-			.object_type = cpu_to_be16(TCG_ALG_ECC),
-			.name_alg = cpu_to_be16(TCG_ALG_SHA256),
-			.object_attributes = cpu_to_be32(TPM2_OA_NULL_KEY),
-			.parameters = {
-				.symmetric = {
-					.algorithm = cpu_to_be16(TCG_ALG_AES),
-					.key_bits = cpu_to_be16(AES_KEYSIZE_128 * BITS_PER_BYTE),
-					.mode = cpu_to_be16(TCG_ALG_CFB),
-				},
-				.scheme = cpu_to_be16(TCG_ALG_NULL),
-				.curve_id = cpu_to_be16(TPM2_ECC_NIST_P256),
-				.kdf = cpu_to_be16(TCG_ALG_NULL),
-			},
-		},
-	};
-	static_assert(sizeof(body) == 40);
-	bool protect = IS_ENABLED(CONFIG_TCG_TPM2_HMAC) && hierarchy != TPM2_RH_NULL;
-	struct tpm_buf *buf = tpm_chip_buf(chip);
-	int rc;
-
-	/* The NULL primary bootstraps the salted session itself. */
-	if (protect) {
-		rc = tpm2_start_auth_session(chip);
-		if (rc)
-			return rc;
-	}
-
-	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
-	if (protect) {
-		__be32 hier_name = cpu_to_be32(hierarchy);
-
-		rc = tpm_buf_append_name(chip, hierarchy, &hier_name, sizeof(hier_name));
-		if (rc)
-			return rc;
-		tpm_buf_append_hmac_session(chip, 0, NULL, 0);
-	} else {
-		tpm_buf_append_u32(buf, hierarchy);
-		tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
-	}
-
-	tpm_buf_append(buf, &body, sizeof(body));
-	rc = tpm_transmit_cmd(chip, 0, "TPM2_CreatePrimary");
-	if (rc)
-		return rc;
-
-	return tpm2_parse_create_primary(chip, buf, handle, hierarchy, name);
+	return __tpm2_create_primary(chip, hierarchy, handle, name, NULL);
 }
 EXPORT_SYMBOL_GPL(tpm2_create_primary);
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 39ebdd5f024f..dd872b548e50 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -10,26 +10,10 @@
  * session, meaning in-flight tampering would be detected and in
  * addition all sensitive inputs and responses should be encrypted.
  *
- * The basic way this works is to use a TPM feature called salted
- * sessions where a random secret used in session construction is
- * encrypted to the public part of a known TPM key.  The problem is we
- * have no known keys, so initially a primary Elliptic Curve key is
- * derived from the NULL seed (we use EC because most TPMs generate
- * these keys much faster than RSA ones).  The curve used is NIST_P256
- * because that's now mandated to be present in 'TCG TPM v2.0
- * Provisioning Guidance'
- *
- * Threat problems: the initial TPM2_CreatePrimary is not (and cannot
- * be) session protected, so a clever Man in the Middle could return a
- * public key they control to this command and from there intercept
- * and decode all subsequent session based transactions.  The kernel
- * cannot mitigate this threat but, after boot, userspace can get
- * proof this has not happened by asking the TPM to certify the NULL
- * key.  This certification would chain back to the TPM Endorsement
- * Certificate and prove the NULL seed primary had not been tampered
- * with and thus all sessions must have been cryptographically secure.
- * To assist with this, the initial NULL seed public key name is made
- * available in a sysfs file.
+ * Derive a P-256 primary in the selected hierarchy and use its public
+ * key to establish a shared secret for salted sessions. The initial
+ * TPM2_CreatePrimary cannot itself be protected. Userspace can certify
+ * the primary and compare its Name with integrity_name in sysfs.
  */
 
 #include "tpm.h"
@@ -39,6 +23,7 @@
 #include <linux/unaligned.h>
 #include <crypto/kpp.h>
 #include <crypto/ecdh.h>
+#include <crypto/hash_info.h>
 #include <crypto/utils.h>
 
 /* maximum number of names the TPM must remember for authorization */
@@ -89,7 +74,7 @@ struct tpm2_auth {
 #ifdef CONFIG_TCG_TPM2_HMAC
 	/* Reuse the salt storage for the key and IV after session setup. */
 	union {
-		u8 salt[EC_PT_SZ];
+		u8 salt[TPM2_MAX_DIGEST_SIZE];
 		u8 scratch[AES_KEY_BYTES + AES_BLOCK_SIZE];
 	};
 	struct aes_enckey aes_key;
@@ -194,7 +179,7 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
 	u16 key_len;
 	u32 len;
 
-	if (!IS_ENABLED(CONFIG_TCG_TPM2_HMAC) && !tpm2_chip_auth(chip)) {
+	if (!tpm2_integrity_enabled(chip) && !tpm2_chip_auth(chip)) {
 		tpm_buf_append_auth(buf, passphrase, passphrase_len);
 		return;
 	}
@@ -252,6 +237,15 @@ void tpm_buf_append_hmac_session(struct tpm_chip *chip, u8 attributes,
 EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
 
 #ifdef CONFIG_TCG_TPM2_HMAC
+static char *integrity_hierarchy = "off";
+module_param(integrity_hierarchy, charp, 0444);
+MODULE_PARM_DESC(integrity_hierarchy,
+		 "TPM2 salting hierarchy: off (default), null, owner, endorsement or platform");
+
+static char *integrity_hash = "sha256";
+module_param(integrity_hash, charp, 0444);
+MODULE_PARM_DESC(integrity_hash,
+		 "TPM2 primary and session hash: sha1, sha256 (default), sha384 or sha512");
 
 /* Both contexts are session nonces. The requested length is in bytes. */
 static void tpm2_kdfa(const struct tpm2_auth *auth, const u8 *key, u32 key_len,
@@ -289,34 +283,20 @@ static void tpm2_derive_cfb_key_iv(struct tpm2_auth *auth, const u8 *newer,
 		  newer, older, sizeof(auth->scratch), auth->scratch);
 }
 
-/*
- * Somewhat of a bastardization of the real KDFe.  We're assuming
- * we're working with known point sizes for the input parameters and
- * the hash algorithm is fixed at sha256.  Because we know that the
- * point size is 32 bytes like the hash size, there's no need to loop
- * in this KDF.
- */
-static void tpm2_KDFe(u8 z[EC_PT_SZ], const char *str, u8 *pt_u, u8 *pt_v,
-		      u8 *out)
+/* KDFe produces one digest using the salting key's Name algorithm. */
+static void tpm2_kdfe(const struct tpm2_salt_key *key, const u8 *x, u8 *salt)
 {
-	struct sha256_ctx sctx;
-	/*
-	 * this should be an iterative counter, but because we know
-	 *  we're only taking 32 bytes for the point using a sha256
-	 *  hash which is also 32 bytes, there's only one loop
-	 */
-	__be32 c = cpu_to_be32(1);
-
-	sha256_init(&sctx);
-	/* counter (BE) */
-	sha256_update(&sctx, (u8 *)&c, sizeof(c));
-	/* secret value */
-	sha256_update(&sctx, z, EC_PT_SZ);
-	/* string including trailing zero */
-	sha256_update(&sctx, str, strlen(str)+1);
-	sha256_update(&sctx, pt_u, EC_PT_SZ);
-	sha256_update(&sctx, pt_v, EC_PT_SZ);
-	sha256_final(&sctx, out);
+	const __be32 counter = cpu_to_be32(1);
+	u16 alg = key->hash_alg;
+	union tcg_hash_ctx ctx;
+
+	tcg_hash_init(alg, &ctx);
+	tcg_hash_update(alg, &ctx, &counter, sizeof(counter));
+	tcg_hash_update(alg, &ctx, salt, EC_PT_SZ);
+	tcg_hash_update(alg, &ctx, "SECRET", sizeof("SECRET"));
+	tcg_hash_update(alg, &ctx, x, EC_PT_SZ);
+	tcg_hash_update(alg, &ctx, key->x, EC_PT_SZ);
+	tcg_hash_final(alg, &ctx, salt);
 }
 
 static int tpm_buf_append_salt(struct tpm_buf *buf, struct tpm_chip *chip,
@@ -387,8 +367,8 @@ static int tpm_buf_append_salt(struct tpm_buf *buf, struct tpm_chip *chip,
 	 * point, we actually only take the x point and discard the y
 	 * point and feed it through KDFe to get the final secret salt
 	 */
-	sg_set_buf(&s[0], chip->null_ec_key_x, EC_PT_SZ);
-	sg_set_buf(&s[1], chip->null_ec_key_y, EC_PT_SZ);
+	sg_set_buf(&s[0], chip->salt_key->x, EC_PT_SZ);
+	sg_set_buf(&s[1], chip->salt_key->y, EC_PT_SZ);
 	kpp_request_set_input(req, s, EC_PT_SZ*2);
 	sg_init_one(d, auth->salt, EC_PT_SZ);
 	kpp_request_set_output(req, d, EC_PT_SZ);
@@ -396,13 +376,8 @@ static int tpm_buf_append_salt(struct tpm_buf *buf, struct tpm_chip *chip,
 	if (rc)
 		goto err_free_req;
 
-	/*
-	 * pass the shared secret through KDFe for salt. Note salt
-	 * area is used both for input shared secret and output salt.
-	 * This works because KDFe fully consumes the secret before it
-	 * writes the salt
-	 */
-	tpm2_KDFe(auth->salt, "SECRET", x, chip->null_ec_key_x, auth->salt);
+	/* Replace the shared secret with the derived salt. */
+	tpm2_kdfe(chip->salt_key, x, auth->salt);
 
 	kpp_request_free(req);
 	crypto_free_kpp(kpp);
@@ -758,90 +733,64 @@ static int tpm2_parse_start_auth_session(struct tpm2_auth *auth,
 		return -EINVAL;
 	memcpy(auth->tpm_nonce, &buf->data[offset], val);
 	/* now compute the session key from the nonces */
-	tpm2_kdfa(auth, auth->salt, sizeof(auth->salt), "ATH",
+	tpm2_kdfa(auth, auth->salt, auth->digest_size, "ATH",
 		  auth->tpm_nonce, auth->our_nonce, auth->digest_size, auth->session_value);
 
 	return 0;
 }
 
-static int tpm2_load_null(struct tpm_chip *chip, u32 *null_key)
+static int tpm2_load_salt_key(struct tpm_chip *chip, u32 *handle)
 {
-	unsigned int offset = 0; /* dummy offset for null seed context */
-	u8 name[SHA256_DIGEST_SIZE + 2];
-	u32 tmp_null_key;
+	struct tpm2_salt_key *key = chip->salt_key;
+	unsigned int offset = 0;
 	int rc;
 
-	rc = tpm2_load_context(chip, chip->null_key_context, &offset,
-			       &tmp_null_key);
-	if (rc != -EINVAL) {
-		if (!rc)
-			*null_key = tmp_null_key;
-		goto err;
-	}
-
-	/* Try to re-create null key, given the integrity failure: */
-	rc = tpm2_create_primary(chip, TPM2_RH_NULL, &tmp_null_key, name);
-	if (rc)
-		goto err;
-
-	/* Return null key if the name has not been changed: */
-	if (!memcmp(name, chip->null_key_name, sizeof(name))) {
-		*null_key = tmp_null_key;
+	rc = tpm2_load_context(chip, key->context, &offset, handle);
+	/* Recreate a lost context only if the original Name still matches. */
+	if (rc == -EINVAL)
+		rc = tpm2_create_salt_key(chip, key, handle);
+	if (!rc)
 		return 0;
-	}
 
-	/* Deduce from the name change TPM interference: */
-	dev_err(&chip->dev, "null key integrity check failed\n");
-	tpm2_flush_context(chip, tmp_null_key);
-	rc = -ENODEV;
-
-err:
-	if (rc) {
-		chip->flags |= TPM_CHIP_FLAG_DISABLE;
-		rc = -ENODEV;
-	}
-	return rc;
+	chip->flags |= TPM_CHIP_FLAG_DISABLE;
+	return -ENODEV;
 }
 
 /**
- * tpm2_start_auth_session() - Create an a HMAC authentication session
- * @chip:	A TPM chip
- *
- * Loads the ephemeral key (null seed), and starts an HMAC authenticated
- * session. The null seed is flushed before the return.
+ * tpm2_start_auth_session() - Start or reuse a salted HMAC session
+ * @chip: TPM chip
  *
- * Returns zero on success, or a POSIX error code.
+ * Return: 0 on success or if bus protection is disabled, otherwise a
+ *         negative error code.
  */
 int tpm2_start_auth_session(struct tpm_chip *chip)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	struct tpm2_auth *auth;
-	u32 null_key;
+	u32 salt_handle;
 	int rc;
 
-	if (chip->auth) {
-		dev_dbg_once(&chip->dev, "auth session is active\n");
+	if (!tpm2_integrity_enabled(chip) || chip->auth)
 		return 0;
-	}
 
 	auth = kzalloc_obj(*auth);
 	if (!auth)
 		return -ENOMEM;
 
-	rc = tpm2_load_null(chip, &null_key);
+	rc = tpm2_load_salt_key(chip, &salt_handle);
 	if (rc) {
 		kfree_sensitive(auth);
 		return rc;
 	}
 
 	auth->session = TPM_HEADER_SIZE;
-	auth->hash_alg = TCG_ALG_SHA256;
-	auth->digest_size = SHA256_DIGEST_SIZE;
+	auth->hash_alg = chip->salt_key->hash_alg;
+	auth->digest_size = tcg_hash_digestsize(auth->hash_alg);
 	auth->salted = true;
 
 	tpm_buf_init(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_START_AUTH_SESS);
 	/* salt key handle */
-	tpm_buf_append_u32(buf, null_key);
+	tpm_buf_append_u32(buf, salt_handle);
 	/* bind key handle */
 	tpm_buf_append_u32(buf, TPM2_RH_NULL);
 	/* nonce caller */
@@ -852,7 +801,7 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	/* append encrypted salt and squirrel away unencrypted in auth */
 	rc = tpm_buf_append_salt(buf, chip, auth);
 	if (rc) {
-		tpm2_flush_context(chip, null_key);
+		tpm2_flush_context(chip, salt_handle);
 		kfree_sensitive(auth);
 		return rc;
 	}
@@ -872,7 +821,7 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 	rc = tpm_ret_to_err(tpm_transmit_cmd(chip, 0, "TPM2_StartAuthSession"));
 	if (!rc)
 		rc = tpm2_parse_start_auth_session(auth, buf);
-	tpm2_flush_context(chip, null_key);
+	tpm2_flush_context(chip, salt_handle);
 
 	if (rc == TPM2_RC_SUCCESS) {
 		chip->auth = auth;
@@ -884,46 +833,55 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 }
 EXPORT_SYMBOL(tpm2_start_auth_session);
 
-static int tpm2_create_null_primary(struct tpm_chip *chip)
-{
-	u32 null_key;
-	int rc;
-
-	rc = tpm2_create_primary(chip, TPM2_RH_NULL, &null_key, chip->null_key_name);
-
-	if (rc == TPM2_RC_SUCCESS) {
-		unsigned int offset = 0; /* dummy offset for null key context */
-
-		rc = tpm2_save_context(chip, null_key, chip->null_key_context,
-				       sizeof(chip->null_key_context), &offset);
-		tpm2_flush_context(chip, null_key);
-	}
-
-	return rc;
-}
-
 /**
- * tpm2_sessions_init() - start of day initialization for the sessions code
+ * tpm2_sessions_init() - Create and save the salting primary when requested
  * @chip: TPM chip
  *
- * Derive and context save the null primary and allocate memory in the
- * struct tpm_chip for the authorizations.
- *
- * Return:
- * * 0		- OK
- * * -errno	- A system error
- * * TPM_RC	- A TPM error
+ * Return: 0 on success, a positive TPM response code or a negative error code.
  */
 int tpm2_sessions_init(struct tpm_chip *chip)
 {
-	int rc;
+	unsigned int offset = 0;
+	u32 hierarchy, handle;
+	int alg, rc;
+
+	alg = match_string(hash_algo_name, HASH_ALGO__LAST, integrity_hash);
+	if (alg >= 0)
+		alg = tpm2_find_hash_alg(alg);
+	if (alg < 0 || !tcg_hash_digestsize(alg)) {
+		dev_err(&chip->dev, "invalid integrity_hash: %s\n", integrity_hash);
+		return -EINVAL;
+	}
 
-	rc = tpm2_create_null_primary(chip);
-	if (rc) {
-		dev_err(&chip->dev, "null key creation failed with %d\n", rc);
-		return rc;
+	if (!strcmp(integrity_hierarchy, "off"))
+		return 0;
+
+	if (!strcmp(integrity_hierarchy, "null")) {
+		hierarchy = TPM2_RH_NULL;
+	} else if (!strcmp(integrity_hierarchy, "owner")) {
+		hierarchy = TPM2_RH_OWNER;
+	} else if (!strcmp(integrity_hierarchy, "endorsement")) {
+		hierarchy = TPM2_RH_ENDORSEMENT;
+	} else if (!strcmp(integrity_hierarchy, "platform")) {
+		hierarchy = TPM2_RH_PLATFORM;
+	} else {
+		dev_err(&chip->dev, "invalid integrity_hierarchy: %s\n", integrity_hierarchy);
+		return -EINVAL;
 	}
 
+	struct tpm2_salt_key *key __free(kfree) = kzalloc_obj(*key);
+	if (!key)
+		return -ENOMEM;
+	key->hierarchy = hierarchy;
+	key->hash_alg = alg;
+	rc = tpm2_create_salt_key(chip, key, &handle);
+	if (rc)
+		return rc;
+
+	rc = tpm2_save_context(chip, handle, key->context, sizeof(key->context), &offset);
+	tpm2_flush_context(chip, handle);
+	if (!rc)
+		chip->salt_key = no_free_ptr(key);
 	return rc;
 }
 #endif /* CONFIG_TCG_TPM2_HMAC */
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index a407050f56b7..6d19e7fb212b 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -156,16 +156,7 @@ struct tpm_chip {
 	/* active locality */
 	int locality;
 
-#ifdef CONFIG_TCG_TPM2_HMAC
-	/* details for communication security via sessions */
-
-	/* saved context for NULL seed */
-	u8 null_key_context[TPM2_MAX_CONTEXT_SIZE];
-	 /* name of NULL seed */
-	u8 null_key_name[TPM2_NULL_NAME_SIZE];
-	u8 null_ec_key_x[EC_PT_SZ];
-	u8 null_ec_key_y[EC_PT_SZ];
-#endif
+	struct tpm2_salt_key *salt_key;
 	struct tpm2_auth *auth;
 };
 
@@ -294,6 +285,11 @@ static inline struct tpm_chip *tpm_default_chip(void)
 }
 #endif
 
+static inline bool tpm2_integrity_enabled(const struct tpm_chip *chip)
+{
+	return IS_ENABLED(CONFIG_TCG_TPM2_HMAC) && chip->salt_key;
+}
+
 static inline struct tpm2_auth *tpm2_chip_auth(struct tpm_chip *chip)
 {
 	return chip->auth;
diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 6bf567ff76e9..6ae9591882ec 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -448,11 +448,8 @@ struct tpm2_context {
  */
 #define TPM2_MAX_NAME_SIZE	(TPM2_MAX_DIGEST_SIZE + 2)
 
-/*
- * Fixed define for the size of a name.  This is actually HASHALG size
- * plus 2, so 32 for SHA256
- */
-#define TPM2_NULL_NAME_SIZE	34
+/* Name of the H-2 storage primary: SHA-256 algorithm ID and digest. */
+#define TPM2_H2_NAME_SIZE	34
 
 /*
  * The maximum number of PCR banks.
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 7aa5c0ae48ba..7c49c63ecfbd 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -235,8 +235,8 @@ static int tpm2_prepare_parent(struct tpm_chip *chip,
 		if (rc)
 			return tpm_ret_to_err(rc);
 		parent = *primary;
-		name_size = TPM2_NULL_NAME_SIZE;
-	} else if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
+		name_size = TPM2_H2_NAME_SIZE;
+	} else if (tpm2_integrity_enabled(chip)) {
 		rc = tpm2_read_public(chip, parent, name);
 		if (rc < 0)
 			return rc;
@@ -475,7 +475,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	u8 *data;
 	int rc;
 
-	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
+	if (tpm2_integrity_enabled(chip)) {
 		rc = tpm2_read_public(chip, blob_handle, blob_name);
 		if (rc < 0)
 			return rc;
-- 
2.47.3


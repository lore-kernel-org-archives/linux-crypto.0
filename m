Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551492;
	b=QndnWgQWTcKXjpSPeJ47xGd97Fbbko2hBVbLV0LsFywAB8fBUdizHcW7+a8mW4OStEsP
	 1TFnPcTfPGU29NdU5qtG5lK2m5cwytFL15HRQ3Y0No08EP0TeQSSQVPCAIJz7tLJ4PIYw
	 KpbupFnV53aOdZxzhR65+siFiPLE/Vjsbrnnx4FgCwa5rlJpIaPGke1//MqCK4S+yb74e
	 M5uQpchghbEMOzC8eFkDYR3xs4A/uCsNU3sLwEMG8wpgRm9goaq32nw3L5NRYulZtnji3
	 u1m9Co++xGbNskcb0448c8xViB7uIdgMM/Lo8mXbrVOu65e8qR/0BUguk4xHuGQdFyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551492;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FZzI2R0DKTdTxSG3KlloPrehevE6f3qZflscrtVRR8E=;
	b=o73GoWYoapLZCKd4QIBzQPyXKUG+h+OXxQnYc2IYCf2AZoxLL/P0hKqRMzTD3SIQ+g4l
	 EeS52SWvTnAft4My9nVfQle51kndVFY8jTglJnbEz21y9voFGF5R0mI58+pM9NZk41/hX
	 ZAu4/kqg9lqJWYQh2WFUD+TSfRY+h7Q5V+gM/BTRMo2yJqwWEwa/SF5g347al4fr6nqDJ
	 YfD57I6CTkeD5ufxOapalH7ab1RJHOyi4YVzc5Uf4vxbrcMx3QchAuYhpgZ+zg2aeBTBA
	 IjubDf1l5JpM3PUXtvn26/loNE15qr/a4AnssLGQB8R5+L+r/2wkyac4O9fpnjzWfYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFs8rfRD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4A416606A31D;
	Thu, 17 Dec 2026 23:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFs8rfRD
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 338FD1F000D9;
	Thu, 17 Dec 2026 23:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551491;
	bh=FZzI2R0DKTdTxSG3KlloPrehevE6f3qZflscrtVRR8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MFs8rfRDACS9a3JaJedAYU62p0i5dr0UlXPgKBMmBW5j0oFsG41yhXCalCyV+dtlK
	 at/GOTqO5VKPvEHjq+e4J8pkIdCx9twkrEg/tJBlctnakY4IY0jpQkvmONHibAJONu
	 6A9MRMcJJrAv2m7jlhDbN+OfXTChLmt1FYYLaYRYaydt+S04EdY7AsQpvIhjuUY38M
	 U4Ce9zwUOGYDNAwq8YHGs1pe1nEymuoCBIAzW1RicCs8BDbQjMFNTCMztN1of6ZKmP
	 HzaxTGmZfhkC76iW71ztPppeTFwNQByvTiwMpjPC4IHLKEQ8KDbt+UN2HEsEQi4nny
	 94qwliAM1Bz+g==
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH v5 04/38] tpm: Look up command attributes once per TPM space command
Date: Fri, 18 Dec 2026 01:50:32 +0200
Message-ID: <20261217235106.2732079-5-jarkko@kernel.org>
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

Validation, command mapping and response mapping each search the same
command table. Look up the attributes once during validation and carry
them through both mapping steps.

Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Cc: linux-integrity@vger.kernel.org
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-cmd.c   |  4 +--
 drivers/char/tpm/tpm2-space.c | 50 +++++++++++++----------------------
 include/linux/tpm.h           |  2 +-
 include/linux/tpm_command.h   |  2 ++
 4 files changed, 22 insertions(+), 36 deletions(-)

diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index d58c306f7d93..431f4fa6111b 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -766,12 +766,10 @@ int tpm2_auto_startup(struct tpm_chip *chip)
 
 int tpm2_find_cc(struct tpm_chip *chip, u32 cc)
 {
-	u32 cc_mask;
 	int i;
 
-	cc_mask = 1 << TPM2_CC_ATTR_VENDOR | GENMASK(15, 0);
 	for (i = 0; i < chip->nr_commands; i++)
-		if (cc == (chip->cc_attrs_tbl[i] & cc_mask))
+		if (cc == (chip->cc_attrs_tbl[i] & TPM2_CC_MASK))
 			return i;
 
 	return -1;
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 5b0f233db898..2fe9049f5428 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -221,19 +221,13 @@ static bool tpm2_map_to_phandle(struct tpm_space *space, void *handle)
 	return true;
 }
 
-static int tpm2_map_command(struct tpm_chip *chip, u32 cc, u8 *cmd)
+static int tpm2_map_command(struct tpm_chip *chip, u32 attrs, u8 *cmd)
 {
 	struct tpm_space *space = &chip->work_space;
 	unsigned int nr_handles;
-	u32 attrs;
 	__be32 *handle;
 	int i;
 
-	i = tpm2_find_cc(chip, cc);
-	if (i < 0)
-		return -EINVAL;
-
-	attrs = chip->cc_attrs_tbl[i];
 	nr_handles = (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
 
 	handle = (__be32 *)&cmd[TPM_HEADER_SIZE];
@@ -247,9 +241,8 @@ static int tpm2_map_command(struct tpm_chip *chip, u32 cc, u8 *cmd)
 	return 0;
 }
 
-static int tpm_find_and_validate_cc(struct tpm_chip *chip,
-				    struct tpm_space *space,
-				    const void *cmd, size_t len)
+static int tpm_find_and_validate_cc(struct tpm_chip *chip, const void *cmd,
+				    size_t len, u32 *cc_attrs)
 {
 	const struct tpm_header *header = (const void *)cmd;
 	int i;
@@ -275,7 +268,8 @@ static int tpm_find_and_validate_cc(struct tpm_chip *chip,
 	if (len < TPM_HEADER_SIZE + 4 * nr_handles)
 		goto err_len;
 
-	return cc;
+	*cc_attrs = attrs;
+	return 0;
 err_len:
 	dev_dbg(&chip->dev, "%s: insufficient command length %zu", __func__,
 		len);
@@ -285,15 +279,15 @@ static int tpm_find_and_validate_cc(struct tpm_chip *chip,
 int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
 		       size_t cmdsiz)
 {
+	u32 attrs;
 	int rc;
-	int cc;
 
 	if (!space)
 		return 0;
 
-	cc = tpm_find_and_validate_cc(chip, space, cmd, cmdsiz);
-	if (cc < 0)
-		return cc;
+	rc = tpm_find_and_validate_cc(chip, cmd, cmdsiz, &attrs);
+	if (rc)
+		return rc;
 
 	memcpy(&chip->work_space.context_tbl, &space->context_tbl,
 	       sizeof(space->context_tbl));
@@ -310,13 +304,13 @@ int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
 		return rc;
 	}
 
-	rc = tpm2_map_command(chip, cc, cmd);
+	rc = tpm2_map_command(chip, attrs, cmd);
 	if (rc) {
 		tpm2_flush_space(chip);
 		return rc;
 	}
 
-	chip->last_cc = cc;
+	chip->last_cc_attrs = attrs;
 	return 0;
 }
 
@@ -356,27 +350,18 @@ static u32 tpm2_map_to_vhandle(struct tpm_space *space, u32 phandle, bool alloc)
 	return TPM2_HT_TRANSIENT | (0xFFFFFF - i);
 }
 
-static int tpm2_map_response_header(struct tpm_chip *chip, u32 cc, u8 *rsp,
-				    size_t len)
+static int tpm2_map_response_header(struct tpm_chip *chip, u8 *rsp)
 {
 	struct tpm_space *space = &chip->work_space;
 	struct tpm_header *header = (struct tpm_header *)rsp;
 	u32 phandle;
 	u32 phandle_type;
 	u32 vhandle;
-	u32 attrs;
-	int i;
 
 	if (be32_to_cpu(header->return_code) != TPM2_RC_SUCCESS)
 		return 0;
 
-	i = tpm2_find_cc(chip, cc);
-	/* sanity check, should never happen */
-	if (i < 0)
-		return -EFAULT;
-
-	attrs = chip->cc_attrs_tbl[i];
-	if (!((attrs >> TPM2_CC_ATTR_RHANDLE) & 1))
+	if (!(chip->last_cc_attrs & BIT(TPM2_CC_ATTR_RHANDLE)))
 		return 0;
 
 	phandle = be32_to_cpup((__be32 *)&rsp[TPM_HEADER_SIZE]);
@@ -416,18 +401,19 @@ struct tpm2_cap_handles {
 	__be32 handles[];
 } __packed;
 
-static int tpm2_map_response_body(struct tpm_chip *chip, u32 cc, u8 *rsp,
-				  size_t len)
+static int tpm2_map_response_body(struct tpm_chip *chip, u8 *rsp, size_t len)
 {
 	struct tpm_space *space = &chip->work_space;
 	struct tpm_header *header = (struct tpm_header *)rsp;
 	struct tpm2_cap_handles *data;
+	u32 cc;
 	u32 phandle;
 	u32 phandle_type;
 	u32 vhandle;
 	int i;
 	int j;
 
+	cc = chip->last_cc_attrs & TPM2_CC_MASK;
 	if (cc != TPM2_CC_GET_CAPABILITY ||
 	    be32_to_cpu(header->return_code) != TPM2_RC_SUCCESS) {
 		return 0;
@@ -525,13 +511,13 @@ int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
 	if (!space)
 		return 0;
 
-	rc = tpm2_map_response_header(chip, chip->last_cc, buf, *bufsiz);
+	rc = tpm2_map_response_header(chip, buf);
 	if (rc) {
 		tpm2_flush_space(chip);
 		goto out;
 	}
 
-	rc = tpm2_map_response_body(chip, chip->last_cc, buf, *bufsiz);
+	rc = tpm2_map_response_body(chip, buf, *bufsiz);
 	if (rc) {
 		tpm2_flush_space(chip);
 		goto out;
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 0f97abc82846..be042af1135d 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -153,7 +153,7 @@ struct tpm_chip {
 #endif /* CONFIG_ACPI */
 
 	struct tpm_space work_space;
-	u32 last_cc;
+	u32 last_cc_attrs;
 	u32 nr_commands;
 	u32 *cc_attrs_tbl;
 
diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 9ea1ee3cbef1..900bb30482a2 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -258,6 +258,8 @@ enum tpm2_cc_attrs {
 	TPM2_CC_ATTR_VENDOR	= 29,
 };
 
+#define TPM2_CC_MASK (BIT(TPM2_CC_ATTR_VENDOR) | GENMASK(15, 0))
+
 enum tpm2_permanent_handles {
 	TPM2_RH_NULL		= 0x40000007,
 	TPM2_RS_PW		= 0x40000009,
-- 
2.47.3


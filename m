Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454896;
	b=G4DSmK6r4wp3p83Qb8zqT6C4Uj933pzFG02Jq92+g4JlzXtS5Jq6fiIdqAilA1GHP5GJ
	 L3VOBjdoIWiM8FEJpYPQXUPoCGmDP2MbYUKGU1wCxBxghaIQ+uV4aZWH8TAWlzdXDmJqU
	 b+bvmLhawy7f2cOQMR8jcDzl98Wr/72vxcUQ9WvrnY7Bt3qrJKY/ctwV5u9z/NTlGQaRy
	 m4NQjsRRrC2fOCyL3eutN9A8iofzXuNt9XnDZfwrtEJHxJmVGj5ya9aI7EChmX6mfxkVV
	 BDSTlSm476jE5cwHQwjLrpPujcnW24pHgyLqhhT+tISWFfQ42+XjtrmWaTse/HuxIGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454896;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WzVvAPE7SxswSzVKC9g3iBwMdNICyujOM2RMA70vOwc=;
	b=ereKEuZZ7uVMquSud9eT1AkguWxsZjy2SP0tIESZ2jDyfX1HN/WQ6HeqK9adwHy+8fBZ
	 AnV2SCPbq+ufp96h3z/PJLtIcRf56mQ3OHvLxlz6hbVRKuRfHluqBBqsx5qiyJdDfkttz
	 XPcwXmCjBXhACHq1Cgipq4H1l63AGaMzo/WCqlF2PkXBGdfxif6vY8530A9a58vC8avty
	 g8rCKo/gwMJ62qyugM/roEQvoUDp/AjnETyE6D/Sk8Okgx01z9nhIT3UMgPVdQ9546goH
	 vfHchNcge6fo4/9R3CPpgqtsF8K3MydmMWgW9G96Kw0qHMwsFp+IfNfwX2vnbebz4mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ft85F77d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CCECB60A383B;
	Wed, 16 Dec 2026 21:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ft85F77d
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DBD391F01562;
	Wed, 16 Dec 2026 21:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454896;
	bh=WzVvAPE7SxswSzVKC9g3iBwMdNICyujOM2RMA70vOwc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ft85F77dvNhM5wxWTqDGjkrAQ9k2xPiGwwXYLW0E1Lk+TF3Iv4L49f54ad6+o4tGI
	 qynLE9BJLQWMXBLgINAED/WF5/NQ8alKQS6ygc84wdNLd/axMDBhGSfidTEuL9RkGr
	 H0VAVlxiJF98mUatzcr1XhvV0AFIQyUJyeDTOEv4YCJBi6VMJxIhNQfA0dB8rQyBM7
	 VzViacw64oZJv1QU+YEW0p2XNZNpvz4vdGOmx/8zrKtXv6AGFSJb+TPDiSh3QUdcDH
	 pVuGilHcWvnKc0crvwlo14BAEB1CSSp8pNtFI4/v3WKuhib5kfSpm9cau8tCBJiWDp
	 BYTwyff6ij4bw==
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
	Sumit Garg <sumit.garg@kernel.org>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH v3 04/37] tpm: Look up command attributes once per TPM space command
Date: Wed, 16 Dec 2026 23:00:38 +0200
Message-ID: <20261216210111.2704474-5-jarkko@kernel.org>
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

Command validation, command mapping and response mapping each look up the
same entry in chip->cc_attrs_tbl. Pass the attributes from
tpm_find_and_validate_cc() to tpm2_map_command() and save them for
tpm2_map_response_header(). This cuts three table searches to one.

Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Cc: linux-integrity@vger.kernel.org
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-space.c | 50 +++++++++++++----------------------
 include/linux/tpm.h           |  2 +-
 2 files changed, 19 insertions(+), 33 deletions(-)

diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 5b0f233db898..947731e14386 100644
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
 
+	cc = chip->last_cc_attrs & (BIT(TPM2_CC_ATTR_VENDOR) | GENMASK(15, 0));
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
 
-- 
2.47.3


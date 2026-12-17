Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551511;
	b=RIbQmlWm3ZDUDzvfQHqcPtUtkKr4aGihe465ZHufjUXy/gjn44TMBhxZ2rthDeH7ye94
	 eTjLA9OAVjysfMPQ2v39j7cnit5X8PXBJ8hd4YS6wqeKC3JUIRZFI3/9IC55Bwlieuum6
	 oQH1ALhDK07z0G3bBcRI8NglBBbPOqxqC2DfzVyasNSpTBn4+mSVTyOMFEpk2mRLPBs3L
	 pA5oEoTnMspXyYJqS/8w/yYlWsEWLpb6H8hb6m7A55OkrSsTT6cLa4iSha/8WmEV7JrIf
	 AzzT0s9Z/Nxkkv3djynQvparEArNm6yMAiDPGL9RqmUWt0OKDKzHtPJUm1Sy8dwiH7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XfEv3tHiqM7sSor0DKy14CfMLjPboEfiwSuCqTMuLHc=;
	b=ey8H9ogVFi5BPS9RkEs++e5mPg5nzYVcVBjKJ0GDeKBV9so7VySxbzSgJFczW1jpxdz5
	 7omtfquwQAFXy6biOeaxPje3PR2VuD4+CCdn3WWLjoWwJuSrSgqJjgMSR5pZlzZXSWn2p
	 rPs/hu/LjmxDJdQcVjHebwzmIM/zZRcQTM+EBhjzyOMfMYZET+VgMK8V0eciXM2xV1hlZ
	 OS2Q0f99SGhVQiaigV9OEE1LsGYQeM0UMKr5iD40GUZctuq/mPDYmNMyjVNdCfgv0L4aI
	 +w46z16mGmpgBh/iX71HWTtXzUVgqE4YvEc2GMrmdOLN3tBQ4Owlx3Ue/bX3mJKj6jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfdJcHCL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A99CE606A32D;
	Thu, 17 Dec 2026 23:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfdJcHCL
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 982871F008B4;
	Thu, 17 Dec 2026 23:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551511;
	bh=XfEv3tHiqM7sSor0DKy14CfMLjPboEfiwSuCqTMuLHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bfdJcHCLc83TNk5IyHf+Yyv+tEakp8Gt81u68aqoXz6w29LHqtZFMjvIGT9xwfJoT
	 1pvLKEVoS8pjmbZqpT6b3cqZv60a/ZRY+8IimuYWCK5py2ss6GrndoLdSUcwgQ1H7D
	 JpGU4u0BUfbeyiPSYvGvDYw4/w/lZ0NcD8GYRDEymr1CBGrUjjNJcWtOHrwh+UVWmU
	 MqDDb/HRzrip6Bv2kI9igmqCeXl88KYxscQaM40TSVFV5B5t5WiB+MoSmY4wH/i12o
	 ezyMBBiluVop+BqBNg+g6OJ0K6lgXzjh8pl2y/7YSAaQFHWrpVex2EfZ9ZPqF40Zzm
	 ry5l00FvBh4/g==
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
Subject: [PATCH v5 09/38] tpm2-sessions: Drop TPM2_NAME_SIZE
Date: Fri, 18 Dec 2026 01:50:37 +0200
Message-ID: <20261217235106.2732079-10-jarkko@kernel.org>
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

TPM2_NAME_SIZE conflates the size of the NULL primary's name with the
maximum size of an object name. Use TPM2_NULL_NAME_SIZE for the former and
TPM2_MAX_NAME_SIZE for the name buffers in struct tpm2_auth.

Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-sysfs.c     | 2 +-
 drivers/char/tpm/tpm2-sessions.c | 2 +-
 include/linux/tpm.h              | 8 +-------
 3 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/drivers/char/tpm/tpm-sysfs.c b/drivers/char/tpm/tpm-sysfs.c
index 88914d605fc9..533b0ae63541 100644
--- a/drivers/char/tpm/tpm-sysfs.c
+++ b/drivers/char/tpm/tpm-sysfs.c
@@ -305,7 +305,7 @@ static ssize_t null_name_show(struct device *dev, struct device_attribute *attr,
 			      char *buf)
 {
 	struct tpm_chip *chip = to_tpm_chip(dev);
-	int size = TPM2_NAME_SIZE;
+	int size = TPM2_NULL_NAME_SIZE;
 
 	bin2hex(buf, chip->null_key_name, size);
 	size *= 2;
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 9f799534c26c..dd38fd3e5113 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -136,7 +136,7 @@ struct tpm2_auth {
 	 * handle, but they are part of the session by name, which
 	 * we must compute and remember
 	 */
-	u8 name[AUTH_MAX_NAMES][2 + SHA512_DIGEST_SIZE];
+	u8 name[AUTH_MAX_NAMES][TPM2_MAX_NAME_SIZE];
 	u16 name_size_tbl[AUTH_MAX_NAMES];
 };
 
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 39b68cb08055..55e4773c7619 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -95,12 +95,6 @@ struct tpm_chip_seqops {
 /* Fixed define for the curve we use which is NIST_P256 */
 #define EC_PT_SZ	32
 
-/*
- * fixed define for the size of a name.  This is actually HASHALG size
- * plus 2, so 32 for SHA256
- */
-#define TPM2_NAME_SIZE	34
-
 /*
  * The maximum size for an object context
  */
@@ -168,7 +162,7 @@ struct tpm_chip {
 	/* saved context for NULL seed */
 	u8 null_key_context[TPM2_MAX_CONTEXT_SIZE];
 	 /* name of NULL seed */
-	u8 null_key_name[TPM2_NAME_SIZE];
+	u8 null_key_name[TPM2_NULL_NAME_SIZE];
 	u8 null_ec_key_x[EC_PT_SZ];
 	u8 null_ec_key_y[EC_PT_SZ];
 	struct tpm2_auth *auth;
-- 
2.47.3


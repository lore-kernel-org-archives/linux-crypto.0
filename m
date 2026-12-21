Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835943;
	b=cwNb0F2CHeW/jGBt2F8XnOEKpLH2JvZV+laqrkxXv0UfR4i8eTmj3x1d5w89yV4oDnrl
	 fBkANUEkgcEVJ2DVY46x6pO5waXJbNKZCbrQwaHDJiZP2gAtjRVf67sbLG5e4+f+Io95c
	 7gVhh/uaqg847LTBawgJC3/LyYmpW9EloGzfgX17aXroDpGPP4+NpBbjbyvuL/o8zv1KH
	 F46bF/h/CRhc5hBS/y2NMCdPJSXqlnHsIxh+N4PKqy0SlhDdCJpi4P2W7Tle3pbCdbjIa
	 cVxqWBXaY//Zy7PrKM1Cqav69DKbfLkLIq48YJwl1QP5HPa8mURNldeSLcrWJZUCmLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kUctIbJ+ZmF9oT91Q8zW2D1QiiBbRyjJbe9doLR3axU=;
	b=LkTff/dbxcZfsbPIcCFp6ay23moyXQVm4MGejvDtgxVSMQ3xbXa+s7WAJSZCqhE3D5hR
	 /ejSF+ZLIS82LTW2XOERi3qg7zihcez3RaXguudtwBGKNPhP4uswLO3JNLO/0Q2Ae3TiB
	 zyFlG+U+tDrEJL3nGBHi3Z8t5lOnUsS1lQpG9cJNFBrFXDgL+8lYFVmMdQoo8jEGdDkrv
	 L5Ocrwezop7pQNmYgPQqpubCAmBWIuquePx4FDu6J8pjbjvmdhOWyyEe2GI/dK2kI+uaN
	 7i3NoJQQRGxi7RnBGHvVMjzJ9xfKs1fS250xwmwKAASmh/5zMh90/TUROMJ+L67VOWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq73H3Hl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A12BD606A31A;
	Mon, 21 Dec 2026 06:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq73H3Hl
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CA9691F000D9;
	Mon, 21 Dec 2026 06:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835943;
	bh=kUctIbJ+ZmF9oT91Q8zW2D1QiiBbRyjJbe9doLR3axU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nq73H3HlICH5ddtUhgUzfhnzIlzR2/ltoZUw2ZZITkAGE+j8u9dwQq0iI+Uo8DUyg
	 IggrbqwFsE6EGJu8K/SCr/fWkCwMAZbKbROelhtQIUcyahgbfONUd7eP3JIrF8aQsb
	 D7jaEqSLfbJUDkNaJ2H56YebX6UPJ8OYDozzOWffQs1p0DxT0h7BqA6HoUUfrfkekO
	 QNEmOt/YxUfZ4rjwJLKR33e9fMbBeVKPqhq6AU1eeUCnBJDMjAa2VMMbsQ+ICO0/h+
	 LJ7fUtGEZygbErEt0Uv8KEGJ266ReJtf7MaN5dz7FHy/J+iviyZzx1tLBt8OlwrJ+I
	 tfwH9JZxP7bEA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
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
Subject: [PATCH v3 05/15] tpm: Allocate work_space only for /dev/tpmrmX
Date: Mon, 21 Dec 2026 08:51:39 +0200
Message-ID: <20261221065150.3010904-6-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221065150.3010904-1-jarkko@kernel.org>
References: <20261221065150.3010904-1-jarkko@kernel.org>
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

tpm_chip_alloc() allocates two 16 KiB buffers for chip->work_space
even when the chip does not expose /dev/tpmrmX.

Allocate the buffers before publishing either cdev, and only if the
chip will expose /dev/tpmrmX. This saves 32 KiB per TPM 1.2 chip and
per TPM2 chip in firmware-upgrade mode.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-chip.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 610bb0a23c6a..634db653c46b 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -311,12 +311,6 @@ struct tpm_chip *tpm_chip_alloc(struct device *pdev,
 	cdev_init(&chip->cdev, &tpm_fops);
 	chip->cdev.owner = THIS_MODULE;
 
-	rc = tpm2_space_init(&chip->work_space);
-	if (rc) {
-		rc = -ENOMEM;
-		goto out;
-	}
-
 	chip->locality = -1;
 	return chip;
 
@@ -362,8 +356,16 @@ EXPORT_SYMBOL_GPL(tpmm_chip_alloc);
 
 static int tpm_add_char_device(struct tpm_chip *chip)
 {
+	bool add_rm = (chip->flags & TPM_CHIP_FLAG_TPM2) &&
+		      !tpm_is_firmware_upgrade(chip);
 	int rc;
 
+	if (add_rm) {
+		rc = tpm2_space_init(&chip->work_space);
+		if (rc)
+			return rc;
+	}
+
 	rc = cdev_device_add(&chip->cdev, &chip->dev);
 	if (rc) {
 		dev_err(&chip->dev,
@@ -373,7 +375,7 @@ static int tpm_add_char_device(struct tpm_chip *chip)
 		return rc;
 	}
 
-	if (chip->flags & TPM_CHIP_FLAG_TPM2 && !tpm_is_firmware_upgrade(chip)) {
+	if (add_rm) {
 		dev_t devt = MKDEV(MAJOR(tpm_devt), chip->dev_num + TPM_NUM_DEVICES);
 		struct device *dev;
 
-- 
2.47.3


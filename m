Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734335;
	b=K1JBtNNFrlC61ZTZ60h3oJx753jzG0QFAHSVOiZcwKcBoLHbro+hQ6S0rPLdTC7mzhhl
	 zMPQU7is5PVc/12hyq8B/+Zfd9QN9R4Z5J2NjjPmIAQwM7+oEdOWu70Ba3K5qKgPLkoTI
	 fxa196JEUr9bMmjgykP7KVNeDNqKE48WLwghuTGZ+nCOnFxeujNVaJKuHKGb/HSgqtGhr
	 17H7HGtRHE2fpOCfxeaUvdFPSljUigYIHN5rgrDQg0bq0vhWbVj0AWF3WS9jA/0nYavX4
	 KGAAMLcRjM7mqqd8GMt3GS3WD7FAyhtT7QxsWegBu2lcILlRj/a7KgxMN/8K/5FU9pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IAZs+ZwIBdpP9zrjnPxepDWw0JserzKI9gP5AUOhgnQ=;
	b=XR49CFfqkjmsjZpDrxmJ8tJkvBQiFcqJ1LFvntTPOs6Ymg8NaTkWq/aVLklNRzOW+8eG
	 Z73PqdEcS4OCQCEDxvB9B4bmvCVNTi/jUpb5KLx2JwB1lt1J8DxBURBXJyp7/x7U8BB2d
	 JEnF4vHm4Us4eXcuLtOd5smLqHGGKbqIqJDwRZaM4cO3Is5Owt3tvwlIld7+gC9DoP9p5
	 N1KYLINcfeuuVDUVvYwputXEYIf9La/o82o/CGMvv/YGFEv/noHW1h9zON8m0vH9rpRh0
	 uErO27KQIjMekb3e3U9cE+XArJI4yb5Lqx6WUAVZyuN1qHjvPFqIRk72xBz4MfeZ9xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSueObCP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 48ED6606A337;
	Sun, 20 Dec 2026 02:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSueObCP
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 55F061F00ACA;
	Sun, 20 Dec 2026 02:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734334;
	bh=IAZs+ZwIBdpP9zrjnPxepDWw0JserzKI9gP5AUOhgnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OSueObCP9shurSjTcmSe6Auv/lhkWQAwlBqL07t7UaGhRXq6yX1nZdHgFejQ3QKFq
	 xJOBKK5567lmbem/LehVNogVJH+UDUsaamSC8tnJEnjwVbm+iaxKqnXU5E4wn/VlgR
	 J7gDC/R9HeyqAMOtTbmLq5HH5Qj0s9XdemvPaODYrJPOHhE1KgkzMAbf4Ixfys7Bzf
	 XLD0kpa2IqW04vTokT2+w2n7cinu6xYkwiJ7/GwVQHvrNB+k6Tfiy36VEXlRlUWanG
	 31mGCAv4i0NTh41Tj9CfbvZhXBYLJKNm2lrGYvy1J83URlE4yOCMr3UdP5bHawNXIG
	 mVmb7Au17g9tA==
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
Subject: [PATCH v2 13/25] tpm: Allocate work_space only for /dev/tpmrmX
Date: Sun, 20 Dec 2026 04:37:36 +0200
Message-ID: <20261220023749.2382873-14-jarkko@kernel.org>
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
index 4fa6b23d14af..8c79d56438c9 100644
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


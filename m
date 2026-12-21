Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838746;
	b=V+NMehlPqqdCdaJaST3W+sWfptFB/xsU8TGxsNFmT8qjaqF71bPaBogq78aarxDpnZQP
	 Nz85sU0ozQ2piOhd1Bx7MoO1p5+hUNYfAJYwZlv+tol9+3hN1eyskom3aTCS1r5qma5yq
	 IFIMN5vv8bLLNbHUJPdhoFhYDP5DMFvPilRf1G4dX0NTxO5b/FqGuv+ZAujJeJDLJ3pg8
	 1s3L8Q1V146tC00MSd+S4MyiS+rz5El0/RLL5xkS3OW2pm7WFLf7teqm4C9qfvwUuZ51G
	 8eDIh9pQmamyx8vkC84AkqRVTsscO5c8t5XtZhoqJvNjsmLvy8jr4GxeKrJRen2/0HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7QDUbKAJY/WJ5n2OBgKmCFt88/OKNyW51K95wf0X7SI=;
	b=lROuxWSEOcq3OKjgp41f5rSFv5babp0oVTOZZKBRRxhBgpS+sjcfu5SVWV+SJa+DxDMf
	 tncMaY0yoXRJOrGeA+c2CvFEprJmxQ5gwwT24XUiU0Wn7hGRG/ooj87WoEw2lNU6NcenD
	 YEzzUBYYvkBO3QyOGhSMfgazNUcpclk41Dvv3W7PcqK9aSbOmpMPR/tLeswNNws6nP97w
	 wzqIZWlrg4eHPJeybOE8bBAaf3PiRu9DUll3yMVovsP+YGywQ6o41MGIgFKU0OQZyrvut
	 e1l+eLhb+ZZdf9ztsIw2LcsKkFPLKxzX1P8xPcOYSOWf16svxOUo5r63D1pAtqbsexg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsiJUCyS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 15A0B606A334;
	Mon, 21 Dec 2026 07:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsiJUCyS
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 689661F000DB;
	Mon, 21 Dec 2026 07:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838745;
	bh=7QDUbKAJY/WJ5n2OBgKmCFt88/OKNyW51K95wf0X7SI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PsiJUCySB44aPTI3btsEBva+Hupq4mK4qCf3TeXTAtYvdr2BrtPPgj9/Fxe/6HJwT
	 tvSw1GpJP82ebWZZ+jyqtwfPQj3q8M0Q6AUUBOpKT2DfDFMS8OaD1IqjHzywJkp2cL
	 an1b2qYRX8wDJ2coRngKAKLXJiJI/i+0s7NXBXtk7zuGe+5lPC4HtDjvWaI7XWpxeh
	 27R2Bndfop1RvVsSOgncaDUthLd0h/wah0QvZEgzSnih4YW7yVceXipWN0yfxTDUHl
	 q5zWD3/SC2V6XekFs/wRWIJ1B9Kye+wGk655jGmki6nJ7YiodMsV+Ck7qSBQ/vtQCS
	 LEPFOdnjPTIqw==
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v4 05/17] tpm: Make chip->dev the parent of the /dev/tpmrmX cdev
Date: Mon, 21 Dec 2026 09:38:28 +0200
Message-ID: <20261221073841.3407880-6-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221073841.3407880-1-jarkko@kernel.org>
References: <20261221073841.3407880-1-jarkko@kernel.org>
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

An open /dev/tpmrmX file pins chip->dev indirectly through the embedded
class device, chip->devs. Use cdev_set_parent() to pin chip->dev directly
and drop chip->devs and its release callback.

Use cdev_add() and cdev_del() for the cdev and device_create() and
device_destroy() for the class device. Keep chip->dev.parent as the
sysfs parent.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-chip.c   | 23 +++++++++++--
 drivers/char/tpm/tpm.h        |  2 --
 drivers/char/tpm/tpm2-space.c | 65 -----------------------------------
 include/linux/tpm.h           |  1 -
 4 files changed, 20 insertions(+), 71 deletions(-)

diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index 0be5dbfaa72e..136880f4b1d9 100644
--- a/drivers/char/tpm/tpm-chip.c
+++ b/drivers/char/tpm/tpm-chip.c
@@ -375,9 +375,24 @@ static int tpm_add_char_device(struct tpm_chip *chip)
 	}
 
 	if (chip->flags & TPM_CHIP_FLAG_TPM2 && !tpm_is_firmware_upgrade(chip)) {
-		rc = tpm_devs_add(chip);
+		dev_t devt = MKDEV(MAJOR(tpm_devt), chip->dev_num + TPM_NUM_DEVICES);
+		struct device *dev;
+
+		cdev_init(&chip->cdevs, &tpmrm_fops);
+		chip->cdevs.owner = THIS_MODULE;
+		cdev_set_parent(&chip->cdevs, &chip->dev.kobj);
+
+		rc = cdev_add(&chip->cdevs, devt, 1);
 		if (rc)
 			goto err_del_cdev;
+
+		dev = device_create(&tpmrm_class, chip->dev.parent, devt, NULL,
+				    "tpmrm%d", chip->dev_num);
+		if (IS_ERR(dev)) {
+			rc = PTR_ERR(dev);
+			cdev_del(&chip->cdevs);
+			goto err_del_cdev;
+		}
 	}
 
 	/* Make the chip available. */
@@ -629,8 +644,10 @@ void tpm_chip_unregister(struct tpm_chip *chip)
 	if (tpm_is_hwrng_enabled(chip))
 		hwrng_unregister(&chip->hwrng);
 	tpm_bios_log_teardown(chip);
-	if (chip->flags & TPM_CHIP_FLAG_TPM2 && !tpm_is_firmware_upgrade(chip))
-		tpm_devs_remove(chip);
+	if (chip->flags & TPM_CHIP_FLAG_TPM2 && !tpm_is_firmware_upgrade(chip)) {
+		device_destroy(&tpmrm_class, chip->cdevs.dev);
+		cdev_del(&chip->cdevs);
+	}
 	tpm_del_char_device(chip);
 }
 EXPORT_SYMBOL_GPL(tpm_chip_unregister);
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 15e8da519a3f..557bda0e3b41 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -137,8 +137,6 @@ int tpm2_prepare_space(struct tpm_chip *chip, const struct tpm_space *space,
 		       u8 *cmd, size_t cmdsiz);
 int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space, void *buf,
 		      size_t *bufsiz);
-int tpm_devs_add(struct tpm_chip *chip);
-void tpm_devs_remove(struct tpm_chip *chip);
 int tpm2_save_context(struct tpm_chip *chip, u32 handle, u8 *buf,
 		      unsigned int buf_size, unsigned int *offset);
 int tpm2_load_context(struct tpm_chip *chip, const u8 *buf,
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index d9e92e371c8a..f9ec416bd29c 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -501,68 +501,3 @@ int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
 	dev_err(&chip->dev, "%s: error %d\n", __func__, rc);
 	return rc;
 }
-
-/*
- * Put the reference to the main device.
- */
-static void tpm_devs_release(struct device *dev)
-{
-	struct tpm_chip *chip = container_of(dev, struct tpm_chip, devs);
-
-	/* release the master device reference */
-	put_device(&chip->dev);
-}
-
-/*
- * Remove the device file for exposed TPM spaces and release the device
- * reference. This may also release the reference to the master device.
- */
-void tpm_devs_remove(struct tpm_chip *chip)
-{
-	cdev_device_del(&chip->cdevs, &chip->devs);
-	put_device(&chip->devs);
-}
-
-/*
- * Add a device file to expose TPM spaces. Also take a reference to the
- * main device.
- */
-int tpm_devs_add(struct tpm_chip *chip)
-{
-	int rc;
-
-	device_initialize(&chip->devs);
-	chip->devs.parent = chip->dev.parent;
-	chip->devs.class = &tpmrm_class;
-
-	/*
-	 * Get extra reference on main device to hold on behalf of devs.
-	 * This holds the chip structure while cdevs is in use. The
-	 * corresponding put is in the tpm_devs_release.
-	 */
-	get_device(&chip->dev);
-	chip->devs.release = tpm_devs_release;
-	chip->devs.devt = MKDEV(MAJOR(tpm_devt), chip->dev_num + TPM_NUM_DEVICES);
-	cdev_init(&chip->cdevs, &tpmrm_fops);
-	chip->cdevs.owner = THIS_MODULE;
-
-	rc = dev_set_name(&chip->devs, "tpmrm%d", chip->dev_num);
-	if (rc)
-		goto err_put_devs;
-
-	rc = cdev_device_add(&chip->cdevs, &chip->devs);
-	if (rc) {
-		dev_err(&chip->devs,
-			"unable to cdev_device_add() %s, major %d, minor %d, err=%d\n",
-			dev_name(&chip->devs), MAJOR(chip->devs.devt),
-			MINOR(chip->devs.devt), rc);
-		goto err_put_devs;
-	}
-
-	return 0;
-
-err_put_devs:
-	put_device(&chip->devs);
-
-	return rc;
-}
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index be042af1135d..f272ca7b174a 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -107,7 +107,6 @@ struct tpm_chip_seqops {
 
 struct tpm_chip {
 	struct device dev;
-	struct device devs;
 	struct cdev cdev;
 	struct cdev cdevs;
 
-- 
2.47.3


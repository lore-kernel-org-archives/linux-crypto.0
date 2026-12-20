Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729089;
	b=AytLNoxgctHMK5igmh6xk6EhRygCCybz0GXofVoKC0Y2hgLfWf3M3J9wesoQoKNKAfJs
	 HOsPdEbCpHc4a255HI6ISf0rof4oOpKxW9hCZPGpQ6kLlAoRbIDO0TuoES+lVbdKpT0hF
	 2iA/foIXK/uVRkn6UhDn/jkJkQtP5N3waN1ulp/MV6HoydSPzhjaM6Dpg0fhg1ctOB/t9
	 9cMD49PRAAGqGHwPEJmR09y/9fAODUk9IjvWmfEGeYJj2dxW/zAmcqr4Ef85w6jnampe3
	 +5m9kB8HUxkv1uoNS7WkUwsPBmNaS/VCRrvRQ+WZ4EpQRJ4Sp8+1WMhBT0Ef+mF+UDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cz+BlZ1WgQbv5GBB1/JX4ptoMknxv7JdkfNALzgvCeA=;
	b=5Ub2KHD0iRYFYyHk0Lv8fSzTbtjIF2c9GkxKQTICIOeTU2lWnGBGMj1rhyPRqTojC2JS
	 VblUrIDAyZFlloqfXNzT1Azmw7DDB4qVFpGIJAjwdc00DzK1KnL0uzce7moH9KVVyCJJs
	 LTe2fdlduZiHItLOkjDFeka+h0GUzIutUWO9jcrqWmdg4RBC/uJsmeEjYcM/zBNqhW/OB
	 Ldc0f4fqUTSsZMoKMR/w8K1AeqmzW9hezzV3vd1i1exfTKRDMVlQbIOe6JCUf6STdJYBq
	 kiM3761XLgpQ1L3JC4BWc+tXoqXseWXxT0/fq4tlsfwh7pruUhS0HJLiRNQhVwHzSEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIpYGGVU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4BDDB606A333;
	Sun, 20 Dec 2026 01:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIpYGGVU
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5C2211F000D9;
	Sun, 20 Dec 2026 01:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729088;
	bh=cz+BlZ1WgQbv5GBB1/JX4ptoMknxv7JdkfNALzgvCeA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hIpYGGVUUX+cxeshdX1GOlgKuBC2csPFGIa7ZNbRGGd9hQo6iYR8Pnc850NpoRaGc
	 7sAocj9WPSU0TXgnDUSTFflVXu4sS01O8j6iPMHtW2l/PWVIpa2LyO5udsn760XnF+
	 QwAQZGTLEOs11ZAlzHV48Ak3jolEkE+juQ+14zcRc7k2JTS0jRIcDMuGuBIFdDFN5N
	 Tip1aQTwGvcLYyjuZmEzhU0ngryzBNpLWWTLh/70cPMxviNbYrcUEQx6WzKBfocFmV
	 FgLDALGjVnNUxTvTWQeZu7UE9WnpU3fO2lCnO/TOUcloWQ9Lvu22B2CzWHNEQykU2d
	 6pAfG+Uucxn4w==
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
Subject: [PATCH 11/25] tpm: Reparent /dev/tpmrmX to chip->dev
Date: Sun, 20 Dec 2026 03:10:22 +0200
Message-ID: <20261220011037.1461168-12-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220011037.1461168-1-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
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

An open /dev/tpmrmX file retains the device, given the class device
pinning.

Pin chip->cdevs to chip->dev directly, and tweak the life-cycle:

1. tpm_chip_register(): call device_register().
2. tpm_chip_unregister(): call device_unregister().

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-chip.c   | 23 +++++++++++--
 drivers/char/tpm/tpm.h        |  2 --
 drivers/char/tpm/tpm2-space.c | 65 -----------------------------------
 include/linux/tpm.h           |  1 -
 4 files changed, 20 insertions(+), 71 deletions(-)

diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
index b5cc885c10a3..1a8a5d9034c7 100644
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
@@ -634,8 +649,10 @@ void tpm_chip_unregister(struct tpm_chip *chip)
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
index 6bc996fe42ca..c0361801566c 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -131,8 +131,6 @@ int tpm2_prepare_space(struct tpm_chip *chip, const struct tpm_space *space,
 		       u8 *cmd, size_t cmdsiz);
 int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space, void *buf,
 		      size_t *bufsiz);
-int tpm_devs_add(struct tpm_chip *chip);
-void tpm_devs_remove(struct tpm_chip *chip);
 int tpm2_save_context(struct tpm_chip *chip, u32 handle, u8 *buf,
 		      unsigned int buf_size, unsigned int *offset);
 int tpm2_load_context(struct tpm_chip *chip, const u8 *buf,
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index d52bfc480a8a..61abe8d6011b 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -535,68 +535,3 @@ int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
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


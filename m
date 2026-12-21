Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835936;
	b=LivqnY59qeMx81MyMOlmSXznsnuu2OfBS1yxNqOnH+wjFiuQWIKfiWsicZxcrg4Gp/US
	 u35l+k/hkl4QBw3ZjuMPo4XiqELD74aU8NCUBHxllgV2hpS/OAUCQLR22w+5Ze161zEPT
	 EyqDcpaCNjJJel9fp4ImI9fUZTGeIRwsblu62CQIpInZADl0FCLYRgl5pyWkDc/6ckGQI
	 7EsvUCjHnow0gL4vMgpeZ/Be2nkg80L64Ead0do/DhWQMg5zHwpOd8MD/cIwWIYJKWMie
	 ngunE7rOgm/Y8nn8g2Ym6XCVMUIczD9k/sqiGaBDn2tVC/TCsPpXDl4WI6ybp1jgowQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9aYAG/zhk2iZk9oupMEMuUO4iWy30JRWusRAnUCF4zc=;
	b=HomoHx4xnaITxsAwV/AM+snY6r2GPTp4fIUI3GW/8XDIp74UdWtmn6tmwcwwCy7nFEPY
	 ihtpfWuCTtZDc01q9WzP6ND5SAcU9dl3zOpUB1BF3I0E67c00RlV+MyXe5xr6qVkWxA8/
	 0sfGux1fV3hNcqQaE9psSDscXWezpk6wg8lewmDAex6DFyVD2IPM0Ls1uSlciBfGoWVlk
	 r7JATd0dUzGdhrgY9KgZDdAbMCDWZlmYcnsJV22sAPTPuAEWjjKt+zSxPBPtrshOdoYO/
	 6MLdAHtvJNNWFJ8Te7bM5vOqkneDpOA4D+dfZqcAZvsKKukWDfZc4a3SFE9guPq9nMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJoGOvH0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 22A98606A31A;
	Mon, 21 Dec 2026 06:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJoGOvH0
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 21F281F00AC4;
	Mon, 21 Dec 2026 06:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835935;
	bh=9aYAG/zhk2iZk9oupMEMuUO4iWy30JRWusRAnUCF4zc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hJoGOvH0S+pjh12+4FmWU4d7XFSCppVJrxvljlHQV3rBvq6T5VgXWGU1W6e8kbGO4
	 0XsyUj+JywlPkn2ngo8hs40P8nayswZaqIuVuhwTIyYIrvJYH9fBvl2G3O5W6k5Vmc
	 AIkZzTcCcmDXGGS6hoUkjKrH8/O4h6bHKgBb5iHZRqoKScyLbKgYEYj17oCvi5Xrx6
	 5fL63YZqU1JtP7yG16l1yDc23EcA/waR72M6Dgc0ISLAMFfS+DRqwWvO+vp7KJPOKQ
	 BrmL/NfTNzN6L588m2ENW5n2Oqba5NoHruGa02YgEywUeCNExTiGy6KcnLH12L1nLl
	 dFnsI9VmarKuQ==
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
Subject: [PATCH v3 03/15] tpm: Make chip->dev the parent of the /dev/tpmrmX cdev
Date: Mon, 21 Dec 2026 08:51:37 +0200
Message-ID: <20261221065150.3010904-4-jarkko@kernel.org>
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
index c624208f4a1f..9d5186e52146 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -495,68 +495,3 @@ int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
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


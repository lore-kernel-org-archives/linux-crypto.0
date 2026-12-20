Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729096;
	b=JWMFy1KgpbqW6f5I0HeAL/KbQM1EkBSuj0VFyVmBczNLHHKu9CagfmBGAW9675Ev/USB
	 4JSqaxMyenKw5zqtFZPJQHvhgk+UuNWzdSfjJtdCTeTDhrhY71VVkrOXJewPdjP2sRWMC
	 ep4dzCZ2s0grbJwhCcwbg0L9MP899aqr/+iexPKdMh3GClST3oBwT68CgrPcVYC6/UNE5
	 zU74r+F6WDkpX7ZVBArrkQO7rgaVfy1L34Ka3WRa3h0Q2Dhppy4uyUTVGDrzU1iP16J1a
	 7B1pVcYtCJKX9iJ6QfMa7SM99ehkNfSvCTFj7DYa+wDrZ4lVpCQkwEiLY0biyIzTlcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729096;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IAZs+ZwIBdpP9zrjnPxepDWw0JserzKI9gP5AUOhgnQ=;
	b=TZ168yhHGhT3w9ZXjuuDDpBP4fCF6c74rOVblisba/JXIvJYEBJTyVBhQEr50SCU+aqQ
	 QyaBMNdaxvbU975qxhJBIidVPVC/BFlewPKUOI2bVJfHqCOWa5dAM8BmRIgiH67zKDQr4
	 /RxkLf8+ezxQKYhvW/YB5+QTDb+BTU3d3m+inIWXNqRXFjVOHi263L2qzh5BEpxeOUqCB
	 izE0tcnZKgzPHM4fZ5CO85aDymeOCKroA0Je0+p5403gLNsRIRj+HZfw6aG/daAplyLMY
	 TesSeVLppO/AT36pWrWGChEHp5/7FpY4Z94qK18cT182xC0BKfrB0yt7dPdc7dE5D6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvfhlUwC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D672A606A336;
	Sun, 20 Dec 2026 01:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvfhlUwC
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DC2AF1F000DB;
	Sun, 20 Dec 2026 01:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729096;
	bh=IAZs+ZwIBdpP9zrjnPxepDWw0JserzKI9gP5AUOhgnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IvfhlUwCzTyHPf6UkyPN6OiEBs0cQZlJaCZ/a5ypuNYWf2dJLwh3L/VIFZfsdolaA
	 tIVOSMfu5REAMQrZeh7nlL8xMPEBreHhbIXEJosrHfDIqvf1c9WHiq34B0JoTK9EYN
	 s4a9YH1lce48bHWLLvBlZ1M6xYhtNno9xti89zm6+vWp5qQLmYVqMQ2iH7aPTMoH6j
	 D3GZF/Bbc+dduXcl6uWpam7zLbd9e4b4U9JiiAajRxBhlGJ1xX1XizqcRiZ1XAe5KO
	 Gxfh+n3ICHm3Ao0BdTBVoZDrBgglfq3bd+NWdiNMc0ri7/OdvCn61MJDt3qeL/MDTy
	 Chg9Gig2/96BQ==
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
Subject: [PATCH 13/25] tpm: Allocate work_space only for /dev/tpmrmX
Date: Sun, 20 Dec 2026 03:10:24 +0200
Message-ID: <20261220011037.1461168-14-jarkko@kernel.org>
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


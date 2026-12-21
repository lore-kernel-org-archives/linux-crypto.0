Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838753;
	b=JgoewYoH8hfSsaU7e2wqZbyAV01ioZ+7Qgrv1SZ8eR8wKydQAMnTwJi4JsJLGdPmYmmV
	 vNNtiwLas3hsGYqG+xbBFmouMARsc0awI4eFRzTboMSa88cC0Zz4ayvYbOJOEDne1Pghz
	 4ZEiVgmSaTHJyyIJS+Cek/i0Dd2pPThAKg75YUfx2GjUL0FZnLkKOxzh3n7JfIE9t0/6B
	 KOWd/kU+hnD2E+EodrHaxs3uwtp6gaxVQ1R8ui07XQsY3VqIOM8dXLuRw2kBP0fwI/7Pe
	 DWa1faX6BRPzSZAclB7Rm4ZBd/nY7dK5aDbsu/yb1iFaKVsxPyzD4WsX05dtss8/dTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838753;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kUctIbJ+ZmF9oT91Q8zW2D1QiiBbRyjJbe9doLR3axU=;
	b=tfSqvTE5Li1suxggMLlQhoQpe/+WA7Y1Q7yhsHPSO3YZYjYOAyT7IWttCQWaiyOLysiT
	 icL26X0NEqIZyoFOeTcYOA+zwLazVpPkpHDtysJMiAGTO9uW5sSdUbZX963ytLY7XG9w8
	 PjvZDYFnIkL0bDZFVVugl+zSMubkbGHvhyMp7OYoqOHDBJAdQJAvxx1pKiErWkOA8X1SX
	 YbsMmORHE9Ai0S25JGQK7HM/ray1WqUbbbMoYPgZ0BVt1aElGmZ7sZtK29+1OrG152ODw
	 z5cwaEGh1AnIbtqHA3vl86dtxzPIitCWPEgaf1+hQ6ELoyr0584nrwPsAOlaabMSSLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxpAJhv8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 533CF606A33B;
	Mon, 21 Dec 2026 07:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YxpAJhv8
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AA6461F000D9;
	Mon, 21 Dec 2026 07:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838753;
	bh=kUctIbJ+ZmF9oT91Q8zW2D1QiiBbRyjJbe9doLR3axU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YxpAJhv8JSoPc3x01vWYNSZcSVAxQANZBQPYOnEv5IvaSEA7H2eBUXi7hODRB30sA
	 x+M76b7H4VMSdFnQeArllEV79SJdsYRwGuh/C1yBfea9wFzDDi+s8fXL9ER/CG/9Dr
	 aoZzHlwGrK9la5kjf7jgxyBLsox+pXzIL9MA9aql/8gEMw8gh6ND5Bxq4uYzPnXgcm
	 Nzbxc+y2RAGapksqb6Fj7myb/0L4paoVBKBrbazzpaZW/yKuFPheuJwvE+nV/lKMAK
	 8fVn9EAg2DocPFNews8tZVKrArtei09PY1sysZRXMiM8nDKd5p9Zg4Dqlws+ha4wQb
	 FqbRxcYxEJSPA==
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
Subject: [PATCH v4 07/17] tpm: Allocate work_space only for /dev/tpmrmX
Date: Mon, 21 Dec 2026 09:38:30 +0200
Message-ID: <20261221073841.3407880-8-jarkko@kernel.org>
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


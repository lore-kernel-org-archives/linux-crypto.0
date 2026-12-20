Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729074;
	b=O1vw39TYRoSZvfsauxq9YCdnIYLxoM8+JBhQB2FoeMqwhpwOJ9hDQXi/NbS0/n3qaG5c
	 PsyDjvIFkdp4i3lVh3Eqz1CJLVJhOKgbk70O5badEB+nhFSu/2FUYEMlb+Co3E4NXeCzQ
	 e8Hb0+Ws03Ul70koCz7iZ//ZP+H3vlQHWxQ8t6BYoEA/V21B2kcz+0X8WQaFQavCDwDNo
	 UArTG9GQoiL7QFATBgweHf0SqTNP0sSuxQ3jo34WLkf9WrTDh4z2t8zCKHm0fnebx3BHZ
	 Nka4dK4EgPZ20NlxaLfMZEGm7aW3xOa2Cq8ziLMWXnwyoko96PjpfGKUUxRejq3XyPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729074;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jBrDycwvqYvtfrYUo6Yxzl+AsYsUz82wD7zUZhECviY=;
	b=GA0hdGo5//2ffXUDK2orFcMczJbmZGTmnLLqd6pZE731lY0IeBJnC/SaPjpPhG+8F/8i
	 A9z4JqPxsuk9pvkleDAXsRiCrMpFyD7h+N56ceMFV3OFcwfavdkIJJ4yn3FFjEoCwsbfb
	 ap2k+U7K1EZVVChiBcLva1ZlAu7oDh3+5Er1Tu+lei1RXu2wFufOuKh0Wrswdwn/XcYr6
	 +GtUe0kLweXIjl+EHygdswkzZ06g3JPEzvQD44QIXhRMd3svyC46zGfc2y76YzdQT3Pyo
	 0Qr9txbVi3gpvwQ/c+5Vq9XsyuNPo5os+Db9Ga5Yja0PUpqaE5Rv4gmOLazDA/CUMPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JK4qghb9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 28734606A32F;
	Sun, 20 Dec 2026 01:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JK4qghb9
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6CDE31F000DB;
	Sun, 20 Dec 2026 01:11:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729074;
	bh=jBrDycwvqYvtfrYUo6Yxzl+AsYsUz82wD7zUZhECviY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JK4qghb9aBCfxc7oRtIMGgie31FfScLoPe9srCBjzFY13g7cyLrJyhbz/klAo7FPb
	 s8QiPLuA9KDdrpyDVinRysEx4UjEqEY/hvzo6Q7cW7O3PodZkJgOvQfOkj9g+Snmpu
	 I8jMlDWD7aoXPp9zHzAi1U9PWeXkD/17zmmzcK46AFu6nKLOF7A6u2lr+tpi/NKW5L
	 htfp9BAoiC03zSr0/Q00cnPvp0FVjHdP7aGyp1U7vbjBnVc6uoSXuvzi+YrzE3szGv
	 nVlUortoQXfdwagc8GCq1xeKq117fLrPMc076Z9o2wTkSVDRJIMMlizktRIxuUGNmX
	 xqG7qpPBDS2hg==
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
Subject: [PATCH 07/25] tpm: tpm_tis: Avoid redundant TPM_STS reads after waiting for VALID
Date: Sun, 20 Dec 2026 03:10:18 +0200
Message-ID: <20261220011037.1461168-8-jarkko@kernel.org>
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

After waiting for TPM_STS_VALID, the TIS driver reads TPM_STS again to
check DATA_EXPECT during command writes or DATA_AVAIL at the end of a
response.

Return the status byte that satisfied the wait and use it for both
checks. Fold the IRQ wait condition into wait_for_tpm_stat() to keep
the status byte available on the interrupt path.

The latency decrease is minimal (measurable but irrelevant in practice),
Unnecessary I/O tapping is overall bad behavior, and bad for stability.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm_tis_core.c | 50 +++++++++++++--------------------
 1 file changed, 19 insertions(+), 31 deletions(-)

diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 1751a0cc283a..1eeee9327be3 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -32,21 +32,6 @@
 
 static void tpm_tis_clkrun_enable(struct tpm_chip *chip, bool value);
 
-static bool wait_for_tpm_stat_cond(struct tpm_chip *chip, u8 mask,
-					bool check_cancel, bool *canceled)
-{
-	u8 status = chip->ops->status(chip);
-
-	*canceled = false;
-	if ((status & mask) == mask)
-		return true;
-	if (check_cancel && chip->ops->req_canceled(chip, status)) {
-		*canceled = true;
-		return true;
-	}
-	return false;
-}
-
 static u8 tpm_tis_filter_sts_mask(u8 int_mask, u8 sts_mask)
 {
 	if (!(int_mask & TPM_INTF_STS_VALID_INT))
@@ -69,14 +54,13 @@ static int wait_for_tpm_stat(struct tpm_chip *chip, u8 mask,
 	DEFINE_WAIT_FUNC(wait, woken_wake_function);
 	unsigned long stop;
 	u8 status;
-	bool canceled = false;
 	u8 sts_mask;
 	int ret = 0;
 
 	/* check current status */
 	status = chip->ops->status(chip);
 	if ((status & mask) == mask)
-		return 0;
+		return status;
 
 	sts_mask = mask & (TPM_STS_VALID | TPM_STS_DATA_AVAIL |
 			   TPM_STS_COMMAND_READY);
@@ -89,9 +73,13 @@ static int wait_for_tpm_stat(struct tpm_chip *chip, u8 mask,
 		ret = -ETIME;
 		add_wait_queue(queue, &wait);
 again:
-		if (wait_for_tpm_stat_cond(chip, sts_mask, check_cancel,
-					   &canceled)) {
-			ret = canceled ? -ECANCELED : 0;
+		status = chip->ops->status(chip);
+		if ((status & sts_mask) == sts_mask) {
+			ret = 0;
+			goto out;
+		}
+		if (check_cancel && chip->ops->req_canceled(chip, status)) {
+			ret = -ECANCELED;
 			goto out;
 		}
 
@@ -118,13 +106,13 @@ static int wait_for_tpm_stat(struct tpm_chip *chip, u8 mask,
 
 	mask &= ~sts_mask;
 	if (!mask) /* all done */
-		return 0;
+		return status;
 	/* process status changes without irq support */
 	do {
 		usleep_range(priv->timeout_min, priv->timeout_max);
 		status = chip->ops->status(chip);
 		if ((status & mask) == mask)
-			return 0;
+			return status;
 	} while (time_before(jiffies, stop));
 	return -ETIME;
 }
@@ -382,12 +370,12 @@ static int tpm_tis_try_recv(struct tpm_chip *chip, u8 *buf, size_t count)
 		goto out;
 	}
 
-	if (wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
-				&priv->int_queue, false) < 0) {
+	status = wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
+				   &priv->int_queue, false);
+	if (status < 0) {
 		size = -ETIME;
 		goto out;
 	}
-	status = tpm_tis_status(chip);
 	if (status & TPM_STS_DATA_AVAIL) {
 		dev_err(&chip->dev, "Error left over data\n");
 		size = -EIO;
@@ -470,15 +458,15 @@ static int tpm_tis_send_data(struct tpm_chip *chip, const u8 *buf, size_t len)
 
 		count += burstcnt;
 
-		if (wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
-					&priv->int_queue, false) < 0) {
+		status = wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
+					   &priv->int_queue, false);
+		if (status < 0) {
 			if (test_bit(TPM_TIS_STATUS_VALID_RETRY, &priv->flags))
 				rc = -EAGAIN;
 			else
 				rc = -ETIME;
 			goto out_err;
 		}
-		status = tpm_tis_status(chip);
 		if (!itpm && (status & TPM_STS_DATA_EXPECT) == 0) {
 			rc = -EIO;
 			dev_err(&chip->dev, "TPM_STS_DATA_EXPECT should be set. sts = 0x%08x\n",
@@ -492,15 +480,15 @@ static int tpm_tis_send_data(struct tpm_chip *chip, const u8 *buf, size_t len)
 	if (rc < 0)
 		goto out_err;
 
-	if (wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
-				&priv->int_queue, false) < 0) {
+	status = wait_for_tpm_stat(chip, TPM_STS_VALID, chip->timeout_c,
+				   &priv->int_queue, false);
+	if (status < 0) {
 		if (test_bit(TPM_TIS_STATUS_VALID_RETRY, &priv->flags))
 			rc = -EAGAIN;
 		else
 			rc = -ETIME;
 		goto out_err;
 	}
-	status = tpm_tis_status(chip);
 	if (!itpm && (status & TPM_STS_DATA_EXPECT) != 0) {
 		rc = -EIO;
 		dev_err(&chip->dev, "TPM_STS_DATA_EXPECT should be unset. sts = 0x%08x\n",
-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211894;
	b=J3BqRYL+U+cM4Ymv2uB3tJKYGCM9BqnPW4pXaXqdwGutdGIF24QzJKd7X02JDcZ5KwDz
	 rx1C9DVxyfJGB3uafgSXEpYxbJhR7u3PTXSmS0mOBgOiBdPTLt0j2ub+wimkSM3+Q8B9M
	 fPZiLTSfghDppF1z4mS4el6Bjv/LKRhVp9o8xJSS+NFSKOnaHTq03X9C0SiIGfrUFC9ql
	 Qw/cv7I5VglGFqB56ez9T8Zx+r9HMiL5Ke1Gqo2xJJkYMMAvOxtlVpy3h6VtAirJbM8gj
	 IiycN1ZMWrhMCrOJDnsWoafiEPTGadiVrP+DE3Kn09fq/GFivyBh3PQboRP/6ViWG7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211894;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W1j10uoXs3rgkvjvXO24lGrmkNSx4M5lSG3NrEdKHJk=;
	b=hozyzO7WqlBqI0IljdLZUfMRveB10203t0+VX3myg1uVHzelBAk0dJbmOnoO3l8aC1yn
	 PTtaA8pc2F35DDB+5MH5Gy2Bb8JNhg0Qr6lkng2GnxALwA1qfNdT8myp26Y8nmcmp37HS
	 56vXklStgTAvdjTkpj/W0tKi3DB8IPunR5yD5nc3vgcO6V4k67zI9gH6gN7GZdWLIFqJw
	 KD9D8Eap7iHga4BtIQLWqVAVhHzjjh7EAKb8qXvjEM7jfQeKiftytTPXIk9FBaGWjiGTU
	 ttmRvcgnFFfG9a5JGlLZ7UVJgaQWgvLNEZzn9nQY/Y+xRzERrLJ0Wwf8Qcys/8U7yrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=WcdpIqJM;
	arc=none smtp.remote-ip=115.124.28.196
Received: from out28-196.mail.aliyun.com (out28-196.mail.aliyun.com [115.124.28.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA1B606A322;
	Wed,  2 Dec 2026 11:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDA1B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=WcdpIqJM
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796211888; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=W1j10uoXs3rgkvjvXO24lGrmkNSx4M5lSG3NrEdKHJk=;
	b=WcdpIqJMYkt+JWFlcWJaJrKV7CmJMtrp3S8s66yh57RlRSZzYmPSB/sK+W4xVfcBeFrybuzVL5pATm3wy9hPeuEnuSSaHy/vMBotFT0cShiG1LpDaRtNaIu6r0wqPZZwdso3QhjaKyo7xXKYNX8k9KEZo6mvNnTPXbtFdkEQVr8=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07155123|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00155726-0.000564291-0.997878;FP=13704562644704914650|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kF2vgwk_1796211886;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kF2vgwk_1796211886 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 19:44:47 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Qunqin Zhao <zhaoqunqin@loongson.cn>,
	Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Yinggang Gu <guyinggang@loongson.cn>,
	Lee Jones <lee@kernel.org>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lin Qiaojie <linqj@xiaopeng.com>
Subject: [PATCH v3] tpm: loongson: reject an undersized DMA window
Date: Wed,  2 Dec 2026 19:44:45 +0800
Message-ID: <20261202114445.37551-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

The Loongson Security Engine MFD driver splits the DMA region described by
the ACPI "dmam_size" property into 16 equal windows, so the TPM engine gets
dmam_size / 16 bytes for a response, while the TPM core passes recv() a
buffer of up to TPM_BUFSIZE (4096) bytes.  A dmam_size below
16 * TPM_BUFSIZE therefore leaves the engine window too small for the
largest response the core can request.

tpm_loongson_recv() bounds the response against the caller's count only.
When the window is smaller than count, a response longer than the window
but no longer than count passes that check, and memcpy() reads past the end
of the TPM engine's window into the following engine windows of the shared
DMA region.  The over-read bytes are then returned as response payload.

Reject such a configuration at probe time: if the TPM engine's window is
smaller than TPM_BUFSIZE, report the value and return -EINVAL instead of
registering a chip that cannot hold a valid response.  Read data_len once
with READ_ONCE() as well, so the bounds check, the copy length and the
returned length all refer to the same value.

Fixes: 5c83b07df9c5 ("tpm: Add a driver for Loongson TPM device")
Suggested-by: Qunqin Zhao <zhaoqunqin@loongson.cn>
Cc: stable@vger.kernel.org
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Changes v2 -> v3:
- Check the TPM engine's DMA window in probe and refuse to register the
  chip when it cannot hold a TPM_BUFSIZE response, instead of reporting an
  error on the receive path.
- Drop the buffer_size bound from tpm_loongson_recv(); the probe-time
  invariant covers it.
- Subject and commit message now describe the DMA window sizing.

Base: d998a300b881 (mainline).

v2 discussion:
  https://lore.kernel.org/all/20261202011913.65166-1-fangxy@xiaopeng.com/

Boundary analysis: the probe-time check establishes
buffer_size >= TPM_BUFSIZE before tpm_chip_register(), and
tpm_try_transmit() clamps the buffer handed to recv() to TPM_BUFSIZE, so
count <= TPM_BUFSIZE.  Rejecting data_len > count then keeps data_len
within the TPM engine's own window, so memcpy() reads [0, data_len) from
inside that window.  READ_ONCE() folds the former repeated loads of
cmd_ret->data_len into a single load.

Testing: builds with W=1 for ARCH=loongarch (defconfig plus
CONFIG_MFD_LOONGSON_SE=y and CONFIG_TCG_LOONGSON=y).  No runtime test, as
no Loongson platform with a Security Engine is available.

 drivers/char/tpm/tpm_loongson.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/char/tpm/tpm_loongson.c b/drivers/char/tpm/tpm_loongson.c
index 9e50250763d1..bbb131097d39 100644
--- a/drivers/char/tpm/tpm_loongson.c
+++ b/drivers/char/tpm/tpm_loongson.c
@@ -4,6 +4,7 @@
 #include <linux/device.h>
 #include <linux/mfd/loongson-se.h>
 #include <linux/platform_device.h>
+#include <linux/tpm_command.h>
 #include <linux/wait.h>
 
 #include "tpm.h"
@@ -19,13 +20,14 @@ static int tpm_loongson_recv(struct tpm_chip *chip, u8 *buf, size_t count)
 {
 	struct loongson_se_engine *tpm_engine = dev_get_drvdata(&chip->dev);
 	struct tpm_loongson_cmd *cmd_ret = tpm_engine->command_ret;
+	u32 data_len = READ_ONCE(cmd_ret->data_len);
 
-	if (cmd_ret->data_len > count)
+	if (data_len > count)
 		return -EIO;
 
-	memcpy(buf, tpm_engine->data_buffer, cmd_ret->data_len);
+	memcpy(buf, tpm_engine->data_buffer, data_len);
 
-	return cmd_ret->data_len;
+	return data_len;
 }
 
 static int tpm_loongson_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz, size_t count)
@@ -58,6 +60,13 @@ static int tpm_loongson_probe(struct platform_device *pdev)
 	tpm_engine = loongson_se_init_engine(dev->parent, SE_ENGINE_TPM);
 	if (!tpm_engine)
 		return -ENODEV;
+
+	if (tpm_engine->buffer_size < TPM_BUFSIZE) {
+		dev_err(dev, "TPM DMA window too small: %u < %u\n",
+			tpm_engine->buffer_size, TPM_BUFSIZE);
+		return -EINVAL;
+	}
+
 	cmd = tpm_engine->command;
 	cmd->cmd_id = SE_CMD_TPM;
 	cmd->data_off = tpm_engine->buffer_off;
-- 
2.50.1


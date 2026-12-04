Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399576;
	b=nrFhSZEP0wK2dgc0Sl6F4pUmjM4BjJF6y8FbtXoHBTcFM77x1lg/WivsTj6jX3lJwEDs
	 SsMzB2W7G8k7Egc7zQoiu6To4J4KSjMG27qZbgX4UThKZ8qWj5ph/b7qfrSdxtW4Ninqs
	 QL7LwLFs3l3FbbYeF0cFV9f+IF9yF/dMiPssdwsyhdqQ0kL43EL7zyeigkxlM2RTXoViI
	 lc8WlNXlAwhSFy+fr3l+eqrIso60cnAn4Afru/NHtZ7X+YLW2GTWPs/Sy17X3LTZKVUAv
	 h5OaKLz5PDCrdbEjfx+lJemxNf/N6+vyf15d6mAZg2QXV4jD7dIbt8bJupqLaaZoJNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399576;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qen2ucY/0/Nq7x1k77IgDIUDGdi94uIHVqBIG5YbUuw=;
	b=HM7HS5LefUDI2sAuyKuKBI69xv9fIvXtk+HAliDHqkWQMth2+mYtL1dlVhKvIkMi9pwG
	 IKuG4YXI8JIyjlrJ2FkFHwdbtY4t6xD1CYPODBMlTJIf5w+pVn58cEbPW2LTr5nIXdkZ4
	 kqPB6pml9ZUpHXAvq4XCXmajE0UW8DmNg0ZyXNoXomjlWAbtt2iAwdrFcUDzA3OJC5wFl
	 n6AVsPYN/HwtzYD0W0ovFzq2jaAW6iP8+6b97wYgu0V+PkMYfWvQYIhxdVI2e8wR1Wloz
	 jdfADin5rQcUyJ0kJs9w3YdIpPsy2Fb6knE4mbJEkBDxMpzwoDpbwQVkdiWrQE/KReQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=rChDjThh;
	arc=none smtp.remote-ip=115.124.28.221
Received: from out28-221.mail.aliyun.com (out28-221.mail.aliyun.com [115.124.28.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF2D606A33B;
	Fri,  4 Dec 2026 15:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF2D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=rChDjThh
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796399570; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=qen2ucY/0/Nq7x1k77IgDIUDGdi94uIHVqBIG5YbUuw=;
	b=rChDjThheB+kcqm6jqOmbKT9bBu0/wZNEPbGqeR1S0GK8Vlv8V4Nzd6ejo67dutdwint1ds2j3I8ajWxmIHPn2VUDoVWcTlaoKdCtqPM9wqg5o97ZaGwmYnJVGUPIe6sPBCsLwX/k0vN5LOyF/4uYJPWs6/TPkPdbUHis57Go1g=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04849852|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00188214-0.000536485-0.997581;FP=13768738939923350682|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kGntQRX_1796399567;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kGntQRX_1796399567 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 23:52:48 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Qunqin Zhao <zhaoqunqin@loongson.cn>,
	Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Lee Jones <lee@kernel.org>,
	Huacai Chen <chenhuacai@kernel.org>,
	Yinggang Gu <guyinggang@loongson.cn>,
	linux-crypto@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lin Qiaojie <linqj@xiaopeng.com>
Subject: [PATCH v4] tpm: loongson: bound the response by the DMA window
Date: Fri,  4 Dec 2026 23:52:46 +0800
Message-ID: <20261204155246.60786-1-fangxy@xiaopeng.com>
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

The Security Engine MFD driver splits the ACPI "dmam_size" DMA region
into SE_ENGINE_MAX (16) equal windows, so the TPM engine holds at most
dmam_size / 16 bytes of response, while the TPM core sizes the recv()
buffer from TPM_BUFSIZE and may raise that constant.

tpm_loongson_recv() only bounds the response against count, so a reply
longer than the engine window but no longer than count makes memcpy()
read into the neighbouring engine windows of the shared DMA region.

Bound the response by the engine window as well and report -EIO when the
engine returns more than it can hold.  Publish the window size in the
first reserved word of tpm_loongson_cmd, so the limit is also available
to the engine, and load data_len once with READ_ONCE() so the checks,
the copy length and the returned length use the same value.

Fixes: 5c83b07df9c5 ("tpm: Add a driver for Loongson TPM device")
Suggested-by: Qunqin Zhao <zhaoqunqin@loongson.cn>
Cc: stable@vger.kernel.org
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Changes v3 -> v4:
- Drop the probe-time rejection; it would stop probing a working platform
  once TPM_BUFSIZE grows past the engine window.
- Bound the response by the engine window on the receive path again.
- Publish the window size in the first reserved word of tpm_loongson_cmd;
  the structure keeps its size and layout.

Base: d998a300b881 (mainline).

v3 discussion:
  https://lore.kernel.org/all/20261202114445.37551-1-fangxy@xiaopeng.com/

Boundary analysis: data_len is loaded once and must not exceed either
count or buffer_size, so memcpy() reads [0, data_len) from inside the
engine window and writes [0, data_len) inside the caller's buffer.

Testing: builds with W=1 for ARCH=loongarch with CONFIG_MFD_LOONGSON_SE
and CONFIG_TCG_LOONGSON enabled.  No runtime test, as no Loongson
platform with a Security Engine is available.

 drivers/char/tpm/tpm_loongson.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/char/tpm/tpm_loongson.c b/drivers/char/tpm/tpm_loongson.c
index 9e50250763d1..59f3947bec5d 100644
--- a/drivers/char/tpm/tpm_loongson.c
+++ b/drivers/char/tpm/tpm_loongson.c
@@ -12,20 +12,22 @@ struct tpm_loongson_cmd {
 	u32 cmd_id;
 	u32 data_off;
 	u32 data_len;
-	u32 pad[5];
+	u32 buffer_size;
+	u32 pad[4];
 };
 
 static int tpm_loongson_recv(struct tpm_chip *chip, u8 *buf, size_t count)
 {
 	struct loongson_se_engine *tpm_engine = dev_get_drvdata(&chip->dev);
 	struct tpm_loongson_cmd *cmd_ret = tpm_engine->command_ret;
+	u32 data_len = READ_ONCE(cmd_ret->data_len);
 
-	if (cmd_ret->data_len > count)
+	if (data_len > count || data_len > tpm_engine->buffer_size)
 		return -EIO;
 
-	memcpy(buf, tpm_engine->data_buffer, cmd_ret->data_len);
+	memcpy(buf, tpm_engine->data_buffer, data_len);
 
-	return cmd_ret->data_len;
+	return data_len;
 }
 
 static int tpm_loongson_send(struct tpm_chip *chip, u8 *buf, size_t bufsiz, size_t count)
@@ -61,6 +63,7 @@ static int tpm_loongson_probe(struct platform_device *pdev)
 	cmd = tpm_engine->command;
 	cmd->cmd_id = SE_CMD_TPM;
 	cmd->data_off = tpm_engine->buffer_off;
+	cmd->buffer_size = tpm_engine->buffer_size;
 
 	chip = tpmm_chip_alloc(dev, &tpm_loongson_ops);
 	if (IS_ERR(chip))
-- 
2.50.1


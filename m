Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206056;
	b=i+sRIeXE64I/z7OXlS0gmhNR5jTkDeHhoRpjXBmDJ52D7Rl0ZxXk2wqC4etBG5i7AVQ4
	 oALls7yym1c8VNpm4sz4lm6Zmne5zg2lxBABa0siVxlsxvcW62xiLbkU4dNiifWqFV5FG
	 4k2XmUz3+YH6koudASbewoZMwb4wKaWRKcMNoqmjo570uIFYtQX2IU4ihbPkvUaDY6QUL
	 KY/hiMs764OjrVPlIfAD+asSFMwZ6ZzRczX5WW/AjffhIIAuJCFlBbORMVLq1ui+/DCfk
	 GGELNJSbdKhugnH6B/0F1URvyrPbu4LcEfp/fiAJgtSEx4awUwms7GLgBBayAx4eGng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PdOxqoS3IkgTc/YWMViumYP5wfOQ117N2SViVjkY960=;
	b=y5pdVU0mZOuUaImjH5yvxG6emjwJIDwg87M3XGauPZjQRRTJU66XRwwP+qD97H9YZhYQ
	 fGEJ8FzSzi1TIFjUofph5oeEOE2ZK51Xufpqll5d0EUJAQhw8r5ieErcsNwXwKV60HCm5
	 G2jl47MWUPC2XSvch5STf5QBQknYEESz4EaC66shY8Fi8ptgBxKphcQU3nfYMUUN1QvN5
	 RExN1ERRJf6FarqalZBxiVhppk34bS1zk6iY6Qn6QZRFCv/nTV2s0XlHVS+VATjqh5VJA
	 X5ZVQvTOabXMFNlbJvJMP8oakEYR/WZBdG1AHdo5HcY0LvaUupdiPbUmUTIxv9glKiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKGbbNwQ;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE68606A693
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE68606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKGbbNwQ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-498f5fa5103so7668746f8f.2
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206054; x=1796810854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdOxqoS3IkgTc/YWMViumYP5wfOQ117N2SViVjkY960=;
        b=EKGbbNwQIyHw93EBWoj50UyvHeQ9AJ39YM6+5s6anK/3axHP89DdbU7pDg3meX13TC
         jevx0b+3eSag/M5bhwe9XhVkArYWkxRTJtmcpVAsHtr04A/0XbW0+LqqFRc58eDtB1uZ
         A7fwJ3pge2rH6GGmXtuaO6sAQrIQZk7PEkY/VbsKBHtwhS2HESUaPgxzTPyG0pYnOT/v
         HxXZubyU+7waFtdiqIle/QtW0g/Oq0esotP26c0EqfT7OZYZ+kARVKteE5Zrpx5fTZiS
         c/XKcXREXSUyxHJnJ94yBFOvQVuQtQ1CvTzIv6V0/ROXAONJympmpbjpvxSho2dEFLF3
         9Fbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206054; x=1796810854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PdOxqoS3IkgTc/YWMViumYP5wfOQ117N2SViVjkY960=;
        b=r2bncNt5bRD8mnQAb6aB2sgSeyRbMNfa6UCUAE6aTiUQWqF4ysMjfJPkazyCdmquUW
         z0jaH09rOhC0QQ/XLwO9/FV9fFfbd1GwwA9U7FKWFb0D4TsIyxY2l+a55el4YADEE71N
         17K8dgmw4EwFeTnOg60qFf8lgjNatyOrtUdWuWcrntQb5RsDzJzdbUNBqkKLH9bt2iN2
         7aBkY7WzrK+JiNPhNp1ViT3NZ8ohlGmxDsFZahYttXxlO0Iinh2S1vsBbp1FliyhOGp4
         1Ix+/tKSIcx+0hIr4z/yh4c5+uYmmsxDVbkuwABXZRLgSEUwBGkI3+KKwBa1aInwPNIG
         wUUw==
X-Gm-Message-State: APuU4Z8LmB5SZ3rOGQWa9gq/vWQaDpMxMP6flVEyqK8O8r+Ywazu2wnf
	fvDawT1o1POZ5zoQ+VE8IC6MFiXWMWQc7uHs/Zah2P5wAgLwiOWab+/X
X-Gm-Gg: AZFdTZeG7RcllgDEUCrP3vJXUiKWiFMOC79WFCB2rvFKrXKhSbrpO/7jpWMHvXQySzp
	F8Ijd1CWewH9NbKvOsmxWkic+VZvZf3fWssc7bXr8whgxHxC0Tpvscd6zHA9BkP75xB1GR4VTKb
	CpxU4sMJaHcklTKYdm/MuiN4k8eKvPp7btkaNnb+RDLUVXOki3GqduHHeWsl6rh2MhIACHXUDWx
	evkvImHbZYQlK87l6tbJVz13cCupGp7laqcLjXk4Ru8MV9hOi2okNBYPmx8ASu8kitoDf38jlRp
	S9f39nqU33gTEuWJXoELl/1DbjzpOrKeCQ6ZLkiO5DXmgWxaRBDcqRg9FkCojxnOT+NAqKHRiGY
	+TmgiRV1repoVr6wR41wXnz1pofRiHZwypx6VNWUxA0khII382uowezmDx7z4l2UGcCUHgbr90a
	Xu1U7oeZnVMgnfSE1zZhSSwemgCvqpBtXgOWvCjbIacr9N+OZ2LOdzIw/hns+DXgvHmPEjIM1Ty
	SN9jr92u29qDhVfnwKLFCSlRJ/aKI8HUrqAzLqaMxNIJV4rV5SVuw5cTPNsTdbnP7MwJkMPrr9h
	KBeVJqOfnD+OA8k3Imlzj83vgHyF2u9tB6ItvmZQlsjX3w==
X-Received: by 2002:a05:6000:616:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4abb5db73c9mr88423500f8f.34.1796206054207;
        Wed, 02 Dec 2026 02:07:34 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:33 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 06/35] crypto: amlogic - Add MMIO helpers
Date: Wed,  2 Dec 2026 11:06:45 +0100
Message-ID: <20261202100714.115460-7-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

Add MMIO access helpers: meson_dma_start() and meson_dma_ready().

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c |  2 +-
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 24 ++++++++++++++++-----
 drivers/crypto/amlogic/amlogic-gxl.h        |  2 ++
 3 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index c458548f29b2..62aa82e1cb5d 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -234,7 +234,7 @@ static int meson_cipher(struct skcipher_request *areq)
 
 	reinit_completion(&mc->chanlist[flow].complete);
 	mc->chanlist[flow].status = 0;
-	writel(mc->chanlist[flow].t_phy | 2, mc->base + ((mc->pdata->descs_reg + flow) << 2));
+	meson_dma_start(mc, flow);
 	wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
 						  msecs_to_jiffies(500));
 	if (mc->chanlist[flow].status == 0) {
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 37224d75edfb..b972df44e8b5 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -22,18 +22,32 @@
 
 #include "amlogic-gxl.h"
 
+void meson_dma_start(struct meson_dev *mc, int flow)
+{
+	u32 offset = (mc->pdata->descs_reg + flow) << 2;
+
+	writel(mc->chanlist[flow].t_phy | 2, mc->base + offset);
+}
+
+static bool meson_dma_ready(struct meson_dev *mc, int flow)
+{
+	u32 offset = (mc->pdata->status_reg + flow) << 2;
+	u32 data = readl(mc->base + offset);
+
+	if (data)
+		writel_relaxed(0xF, mc->base + offset);
+
+	return data;
+}
+
 static irqreturn_t meson_irq_handler(int irq, void *data)
 {
 	struct meson_dev *mc = (struct meson_dev *)data;
 	int flow;
-	u32 p;
 
 	for (flow = 0; flow < mc->flow_cnt; flow++) {
 		if (mc->chanlist[flow].irq == irq) {
-			p = readl(mc->base + ((mc->pdata->status_reg + flow) << 2));
-			if (p) {
-				writel_relaxed(0xF, mc->base +
-					      ((mc->pdata->status_reg + flow) << 2));
+			if (meson_dma_ready(mc, flow)) {
 				mc->chanlist[flow].status = 1;
 				complete(&mc->chanlist[flow].complete);
 				return IRQ_HANDLED;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 5149dc6e9f60..64f2f0e63f12 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -159,6 +159,8 @@ struct meson_alg_template {
 #endif
 };
 
+void meson_dma_start(struct meson_dev *mc, int flow);
+
 int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 		     unsigned int keylen);
 int meson_cipher_init(struct crypto_tfm *tfm);
-- 
2.47.3


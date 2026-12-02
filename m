Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206059;
	b=p2XbUUjRGNz8Gf7u865g+PbL+uAkcwddPZy8NpyPkwcWCzl54e0ZVDl+KT6S0liUTwm/
	 vk6YO7XdttFgqJTkbwMf9hwMllN8WQXFe9nN1rlK7eIs9dAmxMnGjoSUkc4yxljHZSnm6
	 ePi9gyHCbu4eRFM1fszOYxOCRqVkoMPNGTIcbIi068a0cuFBk+rwN1s9LVgN0yZfb5ze8
	 EwZFA998d4a3+Nqeg6PbYRfdWbebvJO+njdphVtzy7xWMUcRSq9lfBEKlhjqy+af0w+3j
	 jZWDGVTEmt68yYKBG+W5CYR2tIJR1KQiU0M+jP57ii1pxxoizuNZpBuO+QGp4VNLa/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h1zk98mqcUoAw2+sqvpYDcg3iCyW4wuZtoKEL3CGKC8=;
	b=KrKfllVACiw1XBr/x9ZDk04GiFUOp5wacv2bHUj306peqDA/vqb3ta7TKeL6GJ5PoUV7
	 67gBpV988ySCTcZoIps9T2EE0I6osZC+ZNRh4/bAoKc8bYo5jKqIoUNSIAoniG/deEFlR
	 w8HYE3Wzg8v0BUCsL/CyP+y/7kHxLU3GRK9TXCSXZzNLSkA79gpm60Ed92Vm7U+7EEWuv
	 d3dv6jBTQeSwUn1s92uCLbxAEBYpQ3t+pBYsv/B1SbqwrhLs7U5J5YpYJwGte8AQDdI6V
	 3fYXabtZL42j70BdHKstETCB/6GFoU50Kt37K8pGhTOCTwfAnOUSG2RbDY8050L+TkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2MeN3SE;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34FC606A33C
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34FC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2MeN3SE
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a357b1c649so7244860f8f.3
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206057; x=1796810857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h1zk98mqcUoAw2+sqvpYDcg3iCyW4wuZtoKEL3CGKC8=;
        b=V2MeN3SEDtJPOP5LoTRuvJmW7oCMI1HMoObY8F6qXUUgxZ9c5mmG3svcYDfzrRhcv+
         ZhWNHMR09aNYZlyBc5I1RsV7EkpW133o+S9b74lwtQhCtTNbfxwhPOmWdmsNmqOSrJAP
         SjUDoL0ho13hHijSuHlqgg58JdblM2Bo08zBSS0NePGJ0WJ49kLLP5KKleSR/fcKp+cE
         O8LbD1XvYW9Ng/xxDMVJFjF/IjWn7mUtrN4WxzPcdxjR6vgaGbWalvwJmnEJ2FV6xiBc
         P1t5HWnrkV9D4Ir11gahdAE/89B5HSOmm97myX1POJqhhw+kFJw8/2bwJ/ShPAKiyW+w
         CwPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206057; x=1796810857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h1zk98mqcUoAw2+sqvpYDcg3iCyW4wuZtoKEL3CGKC8=;
        b=d1TK4w43Kz/UU0Fyqr8j7ySdq1O7OtRz9LuObgKSn4kw6zCwZr/US70Dvl2fJuzK30
         94/RqZ2LniUq9mlukT25v1k2NtQv4iAScoNFhYRmVAP8VDhL5e2YpPuQKZJDYJvq/x9u
         hSC6MwPq0GMdnHdus2CmaPjdbVGYDFMlqpyU6r41exeJlWaE91dFCgrGgngNQJly3ayk
         aF/BwUm0QdbJWsiUW7BePO8Su61P/RR4x0XefcesLUh+70sB0XTRN+l9Z10JWK99fzQ6
         SR0MJTkaTZmHYbjUBoGEjeQFI/du9LTo81X9o57jZLp58Rm/WbGOxQmWLxIx6Rutb8Av
         ZRsw==
X-Gm-Message-State: APuU4Z8vLaTmUitbwRRogBi24+xBEd6Js4xyvYrXcHvxZbkTWPtfAVC3
	dVwxV2W/tCGzCvfwAQFMNLUKUqpw0SLdHXPbiUb58HLvIdodR0vvItT5
X-Gm-Gg: AZFdTZdjvA4JeDkwVVa6CfhPQTJEAAepzGfNZbQ+bECDYtKJsklI0I3sUltnEv68HoQ
	xgu7WUWOJViV1fBGNuSIy9nw0PoCcfV5aAVXz4fhaXXP+wcF+B5vW5dCkta4Q39C1Y7xwmjDfWw
	AVyVgv6wfjVk7+bRLNBVrl0ZeqN/uvvidJQF3CttxI0U7Ucj+OMqF/3DGGjTvwCrdwSXnzC/Ck3
	nGmKqiFPlwEfi4Ba/1OhmoCn7ElcPy2qhqZe5j/YU/1WkJgJAGWttgbOqcKZgYcz4zGvBKihaOs
	YJytZqNMYrB4zHR+aU9t0aani8u/GtnormK70XAN+zNsyhN3MV5N8HBchTaWVKfXdMAiSxLJMOb
	fTKm9TlA5f+01g7XaOCXHaxg2RSTZdNBmQlelYUwDa1Tx6Zed+c89wOr/DiCGXxZ2aF+dj9sJpV
	rYFSM3NYPHmWgQEDPW2KYY7vdAS+wtJA8r2UV+Zr6zBfTEtGI+01PaXJTi60i5/7jAoigCifEy0
	xG+HN44M1iM8rsj7B6ExnAFpFyj/WFPRuYGtkKcCOZLMdbCuuPejq1uYJCWMao9cdE/dnrOT+yO
	7GuZh3ySCetntk6nxn7MniQjgQmqaZ4pSKp3wXA3ixFsrw==
X-Received: by 2002:a05:6000:2dc5:b0:4b3:71c7:42bb with SMTP id ffacd0b85a97d-4b371c74483mr61839647f8f.19.1796206057424;
        Wed, 02 Dec 2026 02:07:37 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:36 -0800 (PST)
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
Subject: [PATCH v15 08/35] crypto: amlogic - Drop status field from meson_flow
Date: Wed,  2 Dec 2026 11:06:47 +0100
Message-ID: <20261202100714.115460-9-jnieto.alaber@gmail.com>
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

This field is used only to check for timeout. But there is more
convenient way to achive the same goal.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 13 +++++++++----
 drivers/crypto/amlogic/amlogic-gxl-core.c   |  1 -
 drivers/crypto/amlogic/amlogic-gxl.h        |  2 --
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index f6c13d8fcb47..cd94296e4d9a 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -228,13 +228,18 @@ static int meson_cipher(struct skcipher_request *areq)
 	}
 
 	reinit_completion(&mc->chanlist[flow].complete);
-	mc->chanlist[flow].status = 0;
 	meson_dma_start(mc, flow);
-	wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
-						  msecs_to_jiffies(500));
-	if (mc->chanlist[flow].status == 0) {
+
+	err = wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
+							msecs_to_jiffies(500));
+	if (err == 0) {
 		dev_err(mc->dev, "DMA timeout for flow %d\n", flow);
 		err = -EINVAL;
+	} else if (err < 0) {
+		dev_err(mc->dev, "Waiting for DMA completion is failed (%d)\n", err);
+	} else {
+		/* No error */
+		err = 0;
 	}
 
 	dma_unmap_single(mc->dev, phykeyiv, keyivlen, DMA_TO_DEVICE);
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 58d56f352dd6..81d0e8731ab1 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -53,7 +53,6 @@ static irqreturn_t meson_irq_handler(int irq, void *data)
 	for (flow = 0; flow < mc->flow_cnt; flow++) {
 		if (mc->chanlist[flow].irq == irq) {
 			if (meson_dma_ready(mc, flow)) {
-				mc->chanlist[flow].status = 1;
 				complete(&mc->chanlist[flow].complete);
 				return IRQ_HANDLED;
 			}
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index e14cd5021add..cf07c5fbc5bf 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -59,7 +59,6 @@ struct meson_desc {
  * @engine:	ptr to the crypto_engine for this flow
  * @keylen:	keylen for this flow operation
  * @complete:	completion for the current task on this flow
- * @status:	set to 1 by interrupt if task is done
  * @irq:	IRQ number for amlogic-crypto
  * @t_phy:	Physical address of task
  * @tl:		pointer to the current ce_task for this flow
@@ -68,7 +67,6 @@ struct meson_desc {
 struct meson_flow {
 	struct crypto_engine *engine;
 	struct completion complete;
-	int status;
 	int irq;
 	unsigned int keylen;
 	dma_addr_t t_phy;
-- 
2.47.3


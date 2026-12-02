Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206255;
	b=ClQeyyU6B9JWE607jMT9vlIdcC7O7nsM/u0n0uE7v2Sg64TpR3KpBPD5xV0NyjjV1Epa
	 WUq5mhg+kMgjJeny/o5ZKYMiaN7d8gTRSkMZFD/xZrwUCkUMDqXPmJ99xw2wruNhgW8CM
	 ztX7FMiSLWWmm9/mKhKJjtW9qb6zz0wptOwlaENskUoXyeuHe38hm15gutuaqNNFj4Fvf
	 MfxQ1ECK1w75EtTo0ORqDs0lhwoDCYRTVew4f2zOWTDku74bL1T2qLiOYIg+RiZgxquWG
	 YkMNWKwXX+VU3pNXw2u0zsWwOeBo5d9e3m8Bs2G0OJICU468QPJ9jNITpLUqbyfGbkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X5YVvV6vHMcU5kHSKr3HyFQG5tHJwE0SH4iS9jSSmfI=;
	b=gNO2bFqmVvR9Ptwg/Ke6zRP44CFAARfmReypvQarRBKnAMxE8UVcSBqHlJ0TJBn/hTdo
	 1GbaEQQy5XBwsWLA6aR9PzYVhYksOLejX7FePWB4QI3LfVjEDJFibZYlZoxcsdOcKjAkf
	 rUAnTyjvPRgD2cJsQvnNOT14D3v4jK7mHStQknOQaRbBzTph16Of+3BoISbstZ5MCb8yy
	 lj6baJ7v4xXxos9g1aWh52nEUL79hjk71m7sLhwV3Nc7BG8geZRqoXqX5rlRzatlo1pvy
	 AkgaDLX55DuhHkV5d+vj6pMoOdOPn+nF5Ei5E7acjFIJyoJH3/eVKaQBeBrPlIIp9xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdttagO1;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0204606A69B
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0204606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cdttagO1
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso117826965e9.0
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206253; x=1796811053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5YVvV6vHMcU5kHSKr3HyFQG5tHJwE0SH4iS9jSSmfI=;
        b=cdttagO1rY0EoBxPHG5tdk5a5Nyi5EUKQkSHpnQRpF3CKjQbV4ZiIAD2Qsshh07BTr
         irEr5ipqWFr+HCGaB+MpmlkAZzaqjaSHzm76C/Fn4HKISijZGvak36jVIx1oNxVckdrO
         8eeGIMqX8K9c4NUxletvBI5nAhEsWrws/ucLfQvMdawoTp3OByFcPIHr0rSVkO0N3fpq
         ouymnlvVFCgAXKDFEMen+J/hQAE9PYDvn2nRBXHnCm3s48nwGmv6QSN0h3bnXG9DuAIa
         07GPmhDx/06b3d1JaqKnBgQ1riFP5+G4SzvPMpTvFYcNPCxP/YiPP3ov8cAmGE5NUqIs
         Adzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206253; x=1796811053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X5YVvV6vHMcU5kHSKr3HyFQG5tHJwE0SH4iS9jSSmfI=;
        b=FIBtvcYHHMEtwlSFAWxmDMzK/T3jTOoj8oQo0s9MpG7+RgdVcEPTnpLwK/PXHCl8wy
         NZLP4r7SzyuZPi00HOM0voETjg9O7Z4Sf9N77Ltwh02WsKwGCcG+u/l3eoEyCWr+TUkw
         UqiLQOXuKFqUC0a4rrG+kpi+bDygJBBBYO+ZVroAMttOb3snC+oFopw0rO5vyufNSVWU
         6qUwu165U3scL3gH96fvVRCeXOF2Zh8pVDopwJZlnA4fh938vnqlw4DXXr/aBJwKBgCF
         Xfy72qqVaLo4O6i95P/Fj4l4oWiSVzIWXPyJUrXl1rm4NhoxzEi+5SBa4hHRtoUtj2Bl
         tzdQ==
X-Gm-Message-State: APuU4Z8NCwtd1357BXbaIF/AOKXKxc1PxnoVbdWcYJ0tbOHS4YI5OhP2
	aBgeFi4LVS6P9eM68qtWCuykvaFH3SOcw4UgaYhnS8/GURWQSK6ndp1V
X-Gm-Gg: AZFdTZdVXiykEJ7IEENGQGscH+lTTMwXgWxHRTR3wfT3hD2pgEbafdyLiIuYCryrRqV
	DOc6CDyuDuO0jDEILGp/w+yW1p0xIrsAbSsNxph8CXwpoGXjYeZBPGgRIXQmgJOvbNYEPQdDiHl
	kk5iJ8RRIwLW1X9tVIzZpK8BQaMePHbfk+E3a5jxsqWKQjPG8rs+Q7XjeAJjHQh7X3P38FOn3hB
	5keoBE963C33i+1/fCWxP/qGFFapsqqYE3DWjFb2MIuez0wKKRnOInQLAHMOz8KnQztbv+aIi93
	T3NTJCiiOMA2rabn5pQO8GzMJW4BWuCBpiHjI2bUmd/fGxoC9bTnmNl/sgJy2KPukc24MbgAEeC
	PwGAe46Bi7kydUeiyEfS9OoGCCyCNswosh8gKCE6zcGx9KepvgnwpPEr3kgx5KXMDIht7vSX66q
	lq0uK+ukeUfkMzQyrd5QlZTRgjVXBdp89sv5kKlMgK9NprJQVmXgFQMkwh0E6eRNYQcCZk/ISH/
	KZkj75wCB+HB6qD21cFGNHTiWDNCQ4Nmz/Il4VlR62w2+sKFJ20iU37qM8hVrPZMoTM5jBdzAhY
	Zqn5j2vbN8NmR6Eo08MTohAbBvHAYJyWe3vshXIZrWFA/Q==
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr841007545e9.15.1796206253209;
        Wed, 02 Dec 2026 02:10:53 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:52 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 26/35] crypto: amlogic: fix probe and algorithm registration error paths
Date: Wed,  2 Dec 2026 11:10:27 +0100
Message-ID: <20261202101036.116145-6-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

Fix error-path issues found during review:

  - meson_allocate_chanlist(): propagate a negative platform_irq_count()
    (e.g. -EPROBE_DEFER) instead of replacing it with -ENODEV, and unwind
    the
    channels already allocated when getting or requesting an IRQ fails.
  - meson_register_algs(): clear algs[i].mc before calling
    meson_unregister_algs(), so the entry that just failed to register is
    not
    unregistered again.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 8ce3f6640753..c11d7d8250ea 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -106,7 +106,9 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 	int i, err;
 
 	mc->flow_cnt = platform_irq_count(pdev);
-	if (mc->flow_cnt <= 0) {
+	if (mc->flow_cnt < 0)
+		return mc->flow_cnt;
+	if (mc->flow_cnt == 0) {
 		dev_err(mc->dev, "No IRQs defined\n");
 		return -ENODEV;
 	}
@@ -117,14 +119,18 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 
 	for (i = 0; i < mc->flow_cnt; i++) {
 		mc->chanlist[i].irq = platform_get_irq(pdev, i);
-		if (mc->chanlist[i].irq < 0)
-			return mc->chanlist[i].irq;
+		if (mc->chanlist[i].irq < 0) {
+			err = mc->chanlist[i].irq;
+			i--;
+			goto error_engine;
+		}
 
 		err = devm_request_irq(mc->dev, mc->chanlist[i].irq,
 				       meson_irq_handler, 0, "aml-crypto", mc);
 		if (err < 0) {
 			dev_err(mc->dev, "Cannot request IRQ for flow %d\n", i);
-			return err;
+			i--;
+			goto error_engine;
 		}
 
 		init_completion(&mc->chanlist[i].complete);
@@ -169,6 +175,7 @@ int meson_register_algs(struct meson_dev *mc, struct meson_alg_template *algs,
 			if (err) {
 				dev_err(mc->dev, "Fail to register %s\n",
 					algs[i].alg.skcipher.base.base.cra_name);
+				algs[i].mc = NULL;
 				meson_unregister_algs(mc, algs, count);
 				return err;
 			}
@@ -178,6 +185,7 @@ int meson_register_algs(struct meson_dev *mc, struct meson_alg_template *algs,
 			if (err) {
 				dev_err(mc->dev, "Fail to register %s\n",
 					algs[i].alg.ahash.base.halg.base.cra_name);
+				algs[i].mc = NULL;
 				meson_unregister_algs(mc, algs, count);
 				return err;
 			}
-- 
2.47.3


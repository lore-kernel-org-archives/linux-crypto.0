Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912506;
	b=AQPmkC76TH+eKS3tphOXTn5t+Nxj4b22NCckJtwuQxS6BSOQvD5eMYk+79kvhRzMlwXo
	 Wb3jsshEgGTwOYxv6xXOujzPuAvwM+IK3VUVvtlwB6Qt0wpfS6Dp5f2CN0lYg5hr/OlcE
	 FdTxIUMbcurL2ZDNuxe1/vaz1S5d8+Ek8HMGIS8InDpTxfJNkFVKjPvlL3fX4G8zy/A9b
	 HtvlLSkG474MgenL2FqqweIWeIlJmRSyAyIrMVcrLg2GNT25amOq9q35mYvcLUl99W94q
	 IxXGpyKH21IahS3oowJn3tmV6rnG3Er0HyCxURLMJ2+Ooxf/fO2qsXHkgnmtJS+WZ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
	b=hJU99etHcloIV97ooZbkT0FOQ/lvjTlAZrIwKTqc/KvKczhb6z0WNF04LPUAPSGapkvk
	 2plvAX1oM8eGXQ84Aj8y3oSr4znAqZweDINLeW6ofS4LL12F7jqcG9H757dRso6dgWDTQ
	 zOMx1dOn5ikwFz/YAadPe0vZTdZiZqgNBcgXfz5uQNDtLrp8xQtkTG8gUc3e8VWduP+gO
	 Vmyo19BV6+4nFRVaHScamS7sQirw/m+nAv0S03RDYTiSaZ2CxX3gmvieLkpMtCa6K4us/
	 PnqGnbNW7P0pkXl2bpgcTRItipkRKM8kXFOOoPTsXv4CVoivXfCGCTdkOI/71UT4oBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2Dt5ghx;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32C260A2605
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 14:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C32C260A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2Dt5ghx
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso17144825e9.3
        for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 06:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912504; x=1797517304; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
        b=b2Dt5ghxAbxhoPSQ4Lk7ZJldA7ZwFPE5tWX4HktIMT0QVF6lwEULIHQPIErnI1Y42g
         foSWNUIXUeF3VRZn8akQ0HpALHdY2I6Bj/RztjS95ZgJLVsMyaExEDb0Q5LQ7Zq2Gh0O
         wDFzyAVq3FAqV4AN3EiTIg6hIhtXG7kA6stA9Rjgbc6zZLbb6vHDx0MQPriW90Cbk9Gy
         ZBCPZJiW+hn2yiRyAnQAHaKRyw8zfbVZT2Om4ajf6Vg0XNyCqGMsY3PUarRJkmwjK2qO
         CVyvr7diwyaSSSqVn+c8gCwhiCmrVkx/pC1mAgRHHz1GEtUfG7m0Bt3eX0ctNz1ENOZo
         A+3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912504; x=1797517304;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
        b=QBn3o0PEwPKYGDlsH/Y5JpcFrJxM2ecKCJO0+eJReX6dVvHxY3lGP6XhOz1Bwwzfws
         SQjYZO94XdcrvRpWm/pwubdDRVDVP/G1ue9HtxJ6vwaEbjF4zhhAo3kbH2KsCxSGzMR1
         sEUUWlHLItYG6l2sEA2gTDe7BH7eyYjJB/cVmq0u0FCC9/fjWcNNm+dgqGGitm0txxhQ
         qYEIEY/z04XsokUjRS34lQr2dOaOuR9C8QvviMkfxzQHjEDr6BQQD1k2HZBdJSr1T3he
         pq7Jp5wapggCMXEF/h/EtP4DlAsAcQodpJAdgM/wDYT7YH07C0aPM+FG0Ai9+cjLuauV
         KwLg==
X-Forwarded-Encrypted: i=1; AL+hErFZSLLyVbQNp8UaYp9GhwFmGvecJwer2SEOezzCQ1KBJJyH02/WsB8sZugq117iJwZ6l92eCicEoB2KUIY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/S+vlitJTzfHRrnGkSWT6ckiuNsBTsvMU+K0ewc/LwVTljz2B5
	en6SNB4DpOPkxJfFvMqK0ReN5WS/8ewbTUhX+ztwZHUIE87rYj28GKMi
X-Gm-Gg: AZFdTZcklTFTRmHYeUisZ33ubnfNBm2fboMsqUDO7g6v951ptli7vQL0BDvw1R33bCH
	S4Pu3Udtg7HPke2EohYQDU5q0opEEPzAo25z4XzNhlLwhIx+nWS2/rPWRxrr1PZoPTuC0vvcXwD
	DY4bU7Rk++efNSSXRgKorSb2QyGIDuqSk1gVzZKCxcwhBhbYqhwE6R90VIVn0TFNMQVdjU9L0c0
	xXXGBkv/RXqsofj5WvxMFEqWTm2k7MTp04dvZ7VYj3u1YYC29kDH+4J3nAIKYzxcBGRgkl2Hh/r
	6XDB8WTjsMwB/Qtp7GKflT6zZtYGygmSJEC37sTA+xcQwAZtVuiKBfUtwQswAwnrkuerXdZtGeC
	t9XP1gGJix25aY+X6xnXixaCoo/9mVO0VPutIbOdBvQmg4n0hEARNJA4n9DHQH5QkfaG6zKftW4
	XzRL9i1sXErLHUEOo8Gy4xkAyZBS5UmQKhAbpKH40iMFiDwrarRkm7scJTEd+f2h+xVTpy9JX8w
	EUf94h3FElfSeiWv8ZS56dnlHfHxOc7bez2IzzDs2IroX768txO3aovXJ8jF8RTJvbwoSQrAboH
	t1CbnuQ/UNFskuV5i8O4rMgFRbvTQEl/D0R1JH7Tive0sWqlBqnDo0t6Dpp3OhVLpWAquWqb3aN
	Z
X-Received: by 2002:a05:600c:3b04:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bc0ed66394mr106336275e9.33.1796912504076;
        Thu, 10 Dec 2026 06:21:44 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:43 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:48 +0000
Subject: [PATCH v5 08/10] soc: qcom: socinfo: Add SXR2250P SoC ID
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1280;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=0TEV+PmG2AXZY3/qzSypHYsOGcmB29liY3lBLwzGes8=;
 b=+pOSr7kkyFb9Was3xR4nGe5C4zX0iV5TuHY39gNpA6joJWl4GSxIEP1LXIYpiIx1xWjrdG6Wy
 acrUvC2+XdyBbmDeKGi3z2xQa5e0LeW5ynJD0C2AgDfSFLHy3IaW8Ph
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 1b18f3d7c061..d63d7864b7b1 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -553,6 +553,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SXR2250P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 1241a26008b6..d33b26d50754 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -170,6 +170,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_SM7635			636
 #define QCOM_ID_SM6650			640
 #define QCOM_ID_SM6650P			641
+#define QCOM_ID_SXR2250P		649
 #define QCOM_ID_IPQ5321			650
 #define QCOM_ID_IPQ5424			651
 #define QCOM_ID_QCM6690			657

-- 
2.56.1


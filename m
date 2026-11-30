Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046407;
	b=rrCbbIKX1cM3m3CpoVHl8mP6c+pdyHO7GZ57hye+hk+v+g0b0l8wvGW4p2Vv0l5n1UI0
	 bj1TjCb6+wVVZZbZYpMabebP/Gum8Sw+WxCc33q5q25PXV7NHRDMTsu16xGUa/Xbynb0k
	 KaNPyWMrZ1tY7nXS6to2woBZEZ0RrgJVGuOmMHfhvaX9cFgfgrRmr9Q8bxKeBMoA23OQf
	 bVd8MGMgK/r9p5SRhpldViU7cC77/d+Zg+Jv2AHd3D4ZFS4rn26ZSeC5Lz8+GDDS5LkMd
	 wyPI/63aHGa58QchJZeRO0elXrobOP/MHnw/bIRzaZm9EJpG0NbzMb+PAulkXyUiTWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
	b=O4geisLI5bbjnzckZCk6JkXL6NZpCyMG3/3btKDpB7dzRm7Awf42GjKF9Rz+k7XebsJh
	 9sjBdAHeAL2heFbAThfywgFzd19hUX3pyzip0/u9s4jR4cG/rdfC8IDRfdC8BpBPYIPYV
	 idcDkWkud+im+a5h1ugFpupc8BS8F3FL7RukKVSzZX6B7hbZ/l3El3tQJe3cEM0Yqlg0z
	 Qn+U5K2jQvanCWaLUmOSmRRAUkt7SXDJ8TnxaJBUw2T3Kmk/EsSlWsH7ibiM+hS0rMU0E
	 GX7oacmS9n/V6a3xrXG4EAdrnbKM/QPvQ2aNeBxfvAT1QQN5iPX6nq/ri5+z9ckQeEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+SfiUuM;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2A6606A320
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 13:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E2A6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+SfiUuM
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso100628545e9.3
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 05:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046405; x=1796651205; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
        b=h+SfiUuMZk8BbwUI2IWl9bsVvC9czHUgrjF7JOo/xI1ol4y0SHbSC/6kNggts4ejGB
         rj5E2xgj2FpvHrgkV3AYhW6cf7HsX2jsS2Qyrwz5MtPzlm0UOcIr1wWWJwt0NneP+JeM
         BRz6wiEG075+Cpehm4IMop+iFTKaVINDa+92z9b+RCGrLzRjkxHtlTcsojPHDrS0Kclf
         odn5/V9IE3UiraFfOrU9sjiM5LrFcd1mX9met3dpWLUHM1CWoehS99Q+tFvHi0AZxfSL
         pgnF19JleNzu4lrN5KmSK9fxlW0+hm8rjoIzg0GuNVj9wz3J95rcKNz+7tfDUJfZojW7
         AOkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046405; x=1796651205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
        b=CW/NBwYFln/9O0gm5cUjALhhGvxIRmnAEy5PM7/Kiy8SeEmMhLBe+sQLf3JqhOFf5l
         WG/2VOVIQa8h4RFUKn1RA4U/6EO+jRuOTScCuUCOT7Zyn1/V5IYfi0kTh6qC5qkJemG7
         PdB/yn3MjO/986ioHEgegC38d2xy6Fz6JEYX6BB/l1bPlEg6vkHGTKe1i63oq08w1HJC
         sFZMiIC+NY6JZhGVxTRgkvfwKdJsx9iHJA8U6GzrHcTN6HSV21rZF5gvo/FwV/BTxLXh
         EL0MQlBTa/6JxV8Tz1Vn1bcHWfht72LWy5PN3v4sFlrqnHU7XL1fUg42GIkj4QA8uUpn
         rZnA==
X-Forwarded-Encrypted: i=1; AL+hErFiUa59fgp2Vs3ty9tZ2ji3Z0DnndRr8fAEnPYoNdhe+ltzxZ2KoFRUa5p/c1oAcHRZmrdFnZfk+Ckm2gk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CGUx83lNUKwNew/YIKxtm65rQCCed2EmVInB221oCXQqmaXf+
	ivYhIuC+DWICjn96niEpokXJb7FtNDBdYWHe6NPV5jz5NOX6P/nLddZ1
X-Gm-Gg: AZFdTZfj0fFsEOejaxZAZoU6ZpuyuLyh4W1slXO3HQRDZQ2eRDZ9GCV/esIJl9CEvr1
	DA0IEBe+M5qwDbnqZ2267Dd+wBMTC5Y34HH20Q6B33rR2KzxFt2mNodHh6SdyLUfsw8tZT1c+Jf
	OD6E7ocvSzJpv2+v7KGfQ3L4+ANBcdDOC4tzCpwj+3Q2GwcX/nEOfjT1A5r0WhOW6qDpGEJUiko
	GhWSHM3MwA32DlX9TxyqnpESJ32IDVbIMibRRgm/EKv2W9NNbDHUVC0BXEzsLGo+QLh2XiparKG
	wnaXLl56/JOWNnPPFJrDni0AeTN0b/aBusUlaVvSI44hMpBJcIBhvtoSaozPBDajs7ePVLbWtVv
	9BunCsfBJ+qXjGT6Rk6sKdj40YcZwOsQutETft6aIVS6WPlY2f0MIeFLSxSivH/hHR41dT4X4cy
	btxRH/KvcZrKtLemSP13zOgRR3tg1/Nd8g6WWsD4UvoOWJFaTLUllQ+Q0W9LTDp1BS7fHd5bdUg
	Ehugfy+reiG5ACtz4kWalOzuBeO6/imQe44w6CnhZtl6HdayDrw6zft4+jq4j2AeIUA7Fk3igvy
	vADQ398y8obyiHo0X3gvXf6+Wgi2pDQyjKJKMQ==
X-Received: by 2002:a05:600c:46c4:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bb888106damr690779085e9.20.1796046405488;
        Mon, 30 Nov 2026 05:46:45 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:44 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:19 +0000
Subject: [PATCH v4 05/12] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
 Halliday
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
Message-Id: <20261130-halliday-dts-v4-5-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=LnBBJKb9fDjzFgKcPxLWG+G1ECrWNheGC13yLk2PP7U=;
 b=c6tUuELqcxoOegptaENauhi8EkPTQw59VHmF2UXlGQ5nr8g3xZFJZd4li8Vxmq/VjhOAL66CR
 MdchfyHGduACh+Pa83YitVwInYpaLuYqAqAQef1ZD3OCkrA7GRsbgSh
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the QMP UFS PHY on the Qualcomm Halliday SoC, which is
compatible with the SM8450 one.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..a42bba9b550d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,qcs615-qmp-ufs-phy
           - const: qcom,sm6115-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,halliday-qmp-ufs-phy
+          - const: qcom,sm8450-qmp-ufs-phy
       - items:
           - enum:
               - qcom,x1e80100-qmp-ufs-phy

-- 
2.55.0


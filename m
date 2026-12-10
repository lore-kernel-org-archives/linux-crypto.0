Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912484;
	b=kp6YhGimo/MVK9VLA02TRmZ3MNiI452xjM2Z3dPlDCFim6Qv2nfwmVg7+dtPeXN9zElU
	 adxv2Wqp2GvT/T6xhOTzDTTd9RmWcB68PEFFXnlhZXq7swdp6upW2fNdaqCO8RL3NctsP
	 gQhBAFhg3L5ZEYQcGWty/K47ghVuWLgMV1fy0aaw0at5YwMiJdxqMRUQArxQCawbhh2GF
	 5CmWE/gGEzsMi/U3/d/xJovF/+IDK2KN48L+lNXBADuDVeE/YvVQNq7edIxm49yA28Stg
	 i3sESqJa+pLbuPdyzla/Em5A6at33yKNOSSXgKnFHJ66xtA/Tz2m6hXGLJVCKkOGjug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
	b=RhKh4nBJd9m4+zboxGbH2W2/UycO2U2aChk85y2wdBiRUsluW3OntzlFZnaMigjvwsjr
	 0nqb+5RQ5tw+e/5lSjAZ/8pPCkZssTZFBuLj5Z030sQWUPwFdY0Gf0VfCPrWfdN83+sWe
	 TSSldKsA7xAwbqxZDQhzJjz8n3V7wApOPLhIaTsohDYCjDFsy0wCXXhg6Clf/l0ADsGMu
	 wYqCjdg5kx+CtYmWGHBd0YgAJy2Xemh+BTGArXvTMP7tjaWg7+r0HMXmsmiti8DAqXGCc
	 /Ld/cSyPwrmO+bf3yTIraGWbtpAzTOy3ImraUeSAwTTnRyNIdN0zpxudKBwv+TR4hZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMLLpjdN;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F06F606A33A
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 14:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F06F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMLLpjdN
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso8017285e9.3
        for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 06:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912482; x=1797517282; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
        b=VMLLpjdN1gjeMG+jOr/obupijte/Et88SZ9RJA39iKWCJKzCRHf+ya79ih0v7+C+ze
         crjYlTc2QXE+Uf/CiQtQr6vXqRiFLEphfgrIpiuUmVoGiPsI8cie80MAYBQE67OZ50Vr
         UnYC/4lBVf9u65axr+wnGHwUy5sT1LndeYbQOWJPnKWA8PThF+IW2SoSxzjbX+6g0MjE
         vTVcRo9LXJTI0M0mGBgXiXeFcew31oB1aY/rAEBGh9FUqfYAtg2/EKAUjDlOo1IlkP2U
         xmQv8zdUxXMoGHl4ZwugkUk5ltk/vOwx741GZppf1JuzRd4quaDtqzHg+pnFkn7mKz6c
         No/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912482; x=1797517282;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
        b=MXCVEl0CsIBHxIgcTBZZIKE6MOoE2TvtjEtEqs72KX4lntj2iKZVHqyKlETh5dJ/tE
         NBCj9JOm7qIPhmG6cM0mbDXK7Jo6uleZ4fntWHXnWv8ShyeeXTs1Zog5jBnUgim+TTHi
         KgNz8qhb69gPcGAipapSnL+9gLruAJKRCdcplahYG//Y4oR3OCxIGMa+4slY9HIuZgDi
         nWQKuQ/xHkTlkpXGoUy1KOtZxtI+Yh5yyCPeCKOxwm3KQm/fBDHKykTyjltLkEAbZyaS
         u9pjVmxYGUJUFCa5jphF1/cfhY38252r5D01/5PTbWSUETV83PW9nI4wrG7GGwMOlMNY
         BJag==
X-Forwarded-Encrypted: i=1; AL+hErG49V4HC67yTB1UHhm4YFF7teKp6K5A5dwNzSlcgUyNTYeCXTxvklIq7VPt0lkDPGC/CNaL9rEncxKPRUs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Y48w84Bf687cjOF3fyVebV6wfbHYpaY0nHBjJ+UxP4c/PmaBQ
	kxwoyTdVDdRVwbStJcguKJpyrXrCLhZHOSKZ0wkKZGdU1A/axtt9LWrw
X-Gm-Gg: AZFdTZetG0oyNHK0Hw2HRQBU9NHqUGZ4eLpkAd51Cply5VRlOeTnuYEZigoHQU7vGqL
	zQyeBoPbGWhIr0m7KuXYSEL60Vp7ZZaNSYCSKQzX70KTznwc3JzB70bgL4oivHS3NCWLID5PQYU
	fiwJNDx5orW6W8qD9Q1Np/RFV+mAcHu3Q7UZ/qVQZfq6Cnf+/u5SkiaZLhQiMR62a5ti0o+/KFL
	nZ6dhCut20B62WdcboxtQV7fBhmnm8LL0+ifxmJx136hkiR/qxSDmSiQugEaWmIhk1WWxJ3UyAf
	OfYoaTq4B92YQh77hBmHHcwD0KLFakyZSmImC2PXZSl1B9bD1lxoOmksD4m80EG9UHCdade+mSC
	85KqxrkppcQj5keUqqcRrndJuLEKI2GVIWj++tQZ5JAL3yPchN4tlY83M0y3vC6cXgrnLSVh/7Y
	PzyBYQCmv7i4ielsm3KxrfDYW5gZShoIsRk2UqcTfBS5bCcgHXW8Q1OE6qNdC8a+peBkbcD+jqm
	28OTEMBxSApX/FRih1rRgUASUlbn8ExXjv4/7lWrK2u3jXSQrMDofOEKUHwtlz1TFvRSzU4a/FR
	N8zUKD78cQOV6LBGby0A6i1D87w9oAHoroKi8FidairtHrUP0i98nbDb5tt0DXubJ2Z8mNJTyzQ
	B
X-Received: by 2002:a05:600c:19c8:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bc0ed2802emr120093225e9.9.1796912482434;
        Thu, 10 Dec 2026 06:21:22 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:21 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:42 +0000
Subject: [PATCH v5 02/10] dt-bindings: arm-smmu: Add Halliday SMMU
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
Message-Id: <20261210-halliday-dts-v5-2-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1185;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=qI1ANHLFSThX6wk6K4wL5yRvpsI7T5zO0ukUGRlM6/8=;
 b=XD+2EFeW2/yrHC52MI9/zGDhIyPvQ48/Ucj+bpbvy2Yh6nulGkGxN8FTSfgk+0MLUBF5GITIv
 spUZUHs5iGgBlVhLcjh40xoU5qf8iRGDMBYgTMnoGoGt23Nn8ONkzL0
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SMMU-500 on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..925afa8cca8d 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -37,6 +37,7 @@ properties:
           - enum:
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
+              - qcom,halliday-smmu-500
               - qcom,hawi-smmu-500
               - qcom,ipq9650-smmu-500
               - qcom,kaanapali-smmu-500
@@ -629,6 +630,7 @@ allOf:
             - enum:
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
+                - qcom,halliday-smmu-500
                 - qcom,hawi-smmu-500
                 - qcom,ipq9650-smmu-500
                 - qcom,kaanapali-smmu-500

-- 
2.56.1


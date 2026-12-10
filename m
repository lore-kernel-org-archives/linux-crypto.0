Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912495;
	b=CRXHmJ2b2mnoP8XQO4wA7GNUlJckfOPmLjQla2QJ3mgbe/6Uy0hApqSk4LQUW2ekcYQT
	 sb5vBUv4Yb5wy2Wx50W9G0WiwG+3f4W7Eci0t6A/y36Djdsm751GFjO8e8TizkzNwCmjh
	 GBDoXyPXf3L1D5fJ6kTC2ydfL7z3EMwzR6ky6UnUbvTWL+xWhZb4DFrgAxoD5oxjyZQfc
	 QZNGXYBMiA9gFAfKVF4YgJRpnUsBbV/aqtq06L4XlZ3k/qLw1Izmz3j6AQPas5TVquG1d
	 AHfsRWjTte72GAYSsfTU3wYE0krh5XWzfjXSrGSDGh9TL1WDhrV8HAfZdvcJl/jvyMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
	b=P1Dgj92pceNpmWYxmD8WW2CZGZRRmQbRNkDBxi9VVc0mE20eFY82Cpb1Hjay8+jroZG5
	 J8cw4uW2JRlHVUt3iCpA2f+IOlLhq+evPnNCgBYCaPhtmXQi/L9K+0Lw1Ryx6Yv/+d8FV
	 PkkIaYRLgWZTR7Hbl8W3hm9PpZRrpx9DaPX33z9OyCjzIJHY15NioJ5T2y8rOadDH4x7A
	 pFm9x1hWnxmW47QVf5T+yk4o48ZcaDkG7oilMPetgn0HbKQD4mm+kbpGCkupgkFRjqAlV
	 HYw84IRYYvxj35RejvRgeezofJnt1APPwTYfSz5Q7VnhZ5Ao9DovQvuWLVmUKG3VlWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4pIxQPX;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A439606A687
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 14:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A439606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4pIxQPX
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so6778555e9.2
        for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 06:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912493; x=1797517293; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=X4pIxQPXky2bY7qYF+hjOD78NdL1ELGF8FtxOxS9KyGGUBkY9w7QGQi/99oQTUMz4C
         6CaHUk/1BhGV60cahmyRkthys5fMIy/uJW8ScDhv/SXLWtmb2I/eNDOprwSDg8o4mvUH
         DxaPyH2YFVTecOJqbzoafS9Zkyt5Ggm+Y9ruOvXyexikjA41PRgP8XyPbdPFr/VSDduE
         XbZBk1uNLbMxXmUbZSbnoQV/z8eHaaCQF2mgHJVoRmVWynQx7hSWQzQSvvj9aaEx+WGY
         mLXivvr4LTxQnYhDTn/JmxgT9l1B7gXMT72bY4YOWsHfW76DvlxQLraCioHAI3qH+VUC
         ttNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912493; x=1797517293;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=kZinZinnmJ5CAXWd66DHCCrAniCLQ4kvycWlG6dPsMAgepFMhu8Gbgi/4GgathW9OB
         qFCCSMYZLNlIC6nlMzA7DibwqIotFZSW0UjQylQDfP+0lWdxE0B4WL105qv7Ach+N8RX
         inuO/gurl6n+ktmqBYWWSfI/dqwG0aah0FMCn5NKYAMlZxlcM8WpKvhvi+9SCUSqtUVT
         Z1sC3R05tnHoivvc8XxxGsLArhlqO3wwftL+FQmmzne+uEON2hoCv3XEA+0ghwX5+qYv
         ettiqauKwZ39IeNfWfNIn5HPPVphOkH9PLlcvG335gw/unwQlMnRbV/ZUYQwAcCekjqz
         XbKQ==
X-Forwarded-Encrypted: i=1; AL+hErHGPUOHkIzUzM+tN14IhjsA0RFi+SULEsXWrwsJrVbz9Jt8vrjKvS8FMoo+YMC9UTf0dsz41nopWgqv0Lo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hLObbIFa6ZexLSehgmGCBYU2wUT54CZe5U2lfm1I1fDsbZ+Ko
	pEfr3SJsCmJ7KOiMTmxQzGAwoohzR7GNSIYRxM5oMyciQz7M6mw9dJlO
X-Gm-Gg: AZFdTZfOm3zr8JsnNWn4m1QousY1NOuHm5rRwkb43YxRjRLQjcJ9UaPzj9/U8I5UqAP
	bR+MgrmNu8xKjUNkE4U9ewiofbwM92MJC6DQ6kc4fWQX3lxUxjUriPAZSSq4R8a01F3If5q68Xo
	Iqdx01z4kfWGlNkROu4yhxmZV1x3+25pG6pHhT9EI19wkToCEBdGL7N/Z4+mOWlcIGt42rULeKt
	ZSqfhZZ4IwD5FxzFIHupLjmur1dIiTfMUnRvjbRDzOyjFhcp2UIHaNsY1wz3yczm2AJ0d5O8+CU
	8Ibhyofu0q52iEnku+66iCKwziU4m8GMPeqKOYwLTp6v8bIncpSkaAmizoJGYHMxoMwGSui99zo
	THl9zdSBgQtzd3oZeudjv2mugd8fKT+v4BABloU5QcvpPAl5BYJmdtFWto9ViEcVJBZ2JP7dsJa
	ASlEbyE2zbeVmm3B+BoHS82RoC4jAciZo+zXLWrevz6oVfpwa7gn6UFNp1wCLLafJFGuLYqrsxe
	rwEY18eo233i6g9goZWgdUQpaEZOedpE6rb+4yxIfdchtLmm5ezDKipnsBiwp8E7R/xbFN7NxtP
	tNqStNN0HLv6/di3CVLzck/r3hIZHc30hN3GrH0aiBlmMJeMmjxQLRlmgX6WVwM8eVgD+eKpTMC
	J
X-Received: by 2002:a05:600c:3b83:b0:4bc:1f4e:ba0c with SMTP id 5b1f17b1804b1-4bc1f4ebccdmr30694645e9.12.1796912493325;
        Thu, 10 Dec 2026 06:21:33 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:32 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:45 +0000
Subject: [PATCH v5 05/10] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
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
Message-Id: <20261210-halliday-dts-v5-5-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=m1sk2hA+3Nxq6t+0dlLFRrQWhQuwxbCLoMu+SE1/ne0=;
 b=TZtxs0l5jlX/tdV3NkOSVg5cQIp+kbW+dRZwweqy730O0zsLzCsOm4II9vimNB+bVfDYD7VQZ
 IMhKSOjAvzICYluZ190nux/I9bIGUYCpPjlzbR8VFLRxVQD+1RaebNb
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
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912499;
	b=CJpT8m9LvvpZmA6EprulGTRYIdLhCsGHRCW/rdRKkIa3Cvhl1lCm78wGuzADE53gNLUQ
	 5hYDlLJZIz9JXSGQghr8YENlnekDjvhUZpcrbeMCZTJb/AoFNY5artJYXrsq9tGbqB4zN
	 AvULIchkjY8C9HCfdvrT/8KfaRNOxcfgoHTQ5FhQwH8eHBLDYpu4X3m604mPibw4TxWG5
	 657Lcqc5pQ8YYS7KErcKNt9K5jnN2yDE0lxC2FBn3Lv5ClhFgN9rRGxfSSVix5KTxOQ3H
	 /V4TD4UiQNdOWo3AdEUSRYAPRhFG3w6u2MmXc72mwAG34lMWCDw35Hsd2I8S+j8+S7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
	b=sSMHrrHvb0gi5jYmn8Wrxu1bRdRZSIxnDxbwM8P3xbEJXpFbY1voVJZfvku0b6mrZhm+
	 R400pVaK1D80u8rUb/+bPRr85mpjNrKW6F7QU4JduzppKG444d3XvEAMfuOKeE+Xsb9Ct
	 huUISZjetSTrzAiLVhe7U8iEUP1ve8XB7CgsOwOzSSCgcdbcNG4yT69fgQkzdgLI1+xpQ
	 RHNOKX583E8LZKBM2ogl4Zp6EzW0eLai3JOg2i8kb4aysJmd/jmjuqYZLse1W0knvCjvd
	 4J/akOeAxRr65OH0HdpejYg0WHnydiJDh9H78ep+reC3egGTMrtEYXEy0S8/LGsLnaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+QjHNyo;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558E5606A685
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 14:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 558E5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+QjHNyo
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso4148745e9.0
        for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 06:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912497; x=1797517297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=C+QjHNyoXam4LYs0FO2Zz+LZircCytaTaE2eqRtWcWWDe6UGePyWLmrjiZIutbP4/Q
         95gaxWcDIAFJa+o62GGMlHPlhUYtKZfpvPUghUvBsR0RC81s2lP2M0DBIDdK6hzsYf94
         QEt9ffc5qhkV6A2rsuZO4mu8KXf3+lqMEhGHeaj0u1nnFzlNfLqJP2VrE0OZZ2L9Xs+z
         3hRDnEVgrazomrMzF9EN8SzrVtRxlZDWb7Y5oAJeaEOiUj3FOwJmF4z6S6kXxlGuys5R
         hj1z6afLZFJG7wulFd46CjhuCQEdxWcAN2TZ3TP4y6jf1SOsVC9Yf6fInokeSfQL3aa3
         zEHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912497; x=1797517297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=w1AemUDCTVU7MY2oLqI/hLMHbVn0q1jO2HcB7YXZ2BFYUPKQ7had5LlqtIgVDF8QCu
         LDkszg8cpUWA5d7buiQeAY7th7ODHhydGj0uSPJ6FBwZ5lkp2SJzEdCl1+nUzLs/jDxI
         4+3eTfpHUzI/0ShXj8ji3elJOUqqdallF1ksu5yqm5PUTKo8HjloQScLTux50FwGLeF3
         hCC2tQ1L1XbAXgaupzs6J/njh9gw+JIwBpuGSdTAmaMKfdPofUw3bQ9P2cDE73rX0Epn
         4ux4BqhvabTKMiKJmMuGA+MHtZXXLNVqtGVChJHmrntDzVpnu3ibYA0iu1wYUKGcO5ts
         xo8w==
X-Forwarded-Encrypted: i=1; AL+hErFrScr2es7kZauNKcWv21tZQvX1ptAdGmugG1Cb9f4e5rjfhWwBDtCh7AvYkS77q6bAWLWZdfQD2qGeoOY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BDcNkFJG16AW9jylmhRQDeviFrnbAhVSxNeKF/y/czKk4gutE
	KgP8wKrYIDq285Nl2Nibs/P9GdOz512LhwiJsEDrx8IY8bsCmghriaw4
X-Gm-Gg: AZFdTZeMeQfjTUaUMZWBZcF0+KuqAywc8hju4d7oO3HoYwZrFEvj82D06DkP5vnqmKD
	dGL8Qc7SH28dH4u7/R/0vcasbbhVxe87Hg6RLY/tVG64kvTGk35u1i1VdXkGa7OexSriJp4jpAK
	7ywDkjHaDD8jlaC5o8G4EymE233GGfzDQbCpHALOc7cskS+r/ajTZsHPZ6HTjh9XpD9/6f7/gto
	PgJJ3BxDNjE6DJTr1jxnjVjyDD8VuAasdH0kFRAKGvym/HZ9MTtusu7i3t3u0Dvm3XbYH6GSsxH
	zZBFwETUrUZ4xoHiI9AHA2U1vkmawZzjGX6nRFi6YQ0dLLjozqi4MI+RRr0g9k0fDUGOobZoyNU
	/ELDXX9Q6CeE0rfZCJs2hChp4cM2nbz16LfBZC5SvWNVkH2p4IsULmbNeltyEMAANJO1JUbSqk7
	ALnA6XqbaCNpuDGwJOJV48nkDp5EJVBakBsjppIgxSIz+RomPnu8D2eciWP3MqU+P5s519DprgA
	nvCguM5q4mWTxptAGTKpJY7lC8Pv83mYBfVFnYsLxlooglxqiBxfAqznM6Zbz2mhcIfr46y0CfU
	qDWickaEx/XqS5HWsjfmPQWGlU8clPhBptVXDaFeJ4ELWD0atEWkcu3XXRvvIchI6Pl+jfQ49B9
	Bn/JKSmTHqQx4CKi9z614yg==
X-Received: by 2002:a05:600c:8107:b0:4bb:aa4f:c022 with SMTP id 5b1f17b1804b1-4bc0eccb770mr115312895e9.2.1796912496658;
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:46 +0000
Subject: [PATCH v5 06/10] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Halliday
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
Message-Id: <20261210-halliday-dts-v5-6-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1025;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gx6+oorRYQxdJ88+wpQwCGVo7rFRDE93IJC+jVTJI3c=;
 b=vHyrGsk8Xs5lXX4jMu9nh5UixIweBLHnMc7a5tiyvLVlsp/HQWXzPE+Xg5c0XnR2vmx9cttVU
 EQnauaOZ+8kB8pyGeG1XUdUJooBllDvU0xQYYE6QdPLUS2OdrrkToME
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 51068bfc7af6..233edc9afcd5 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -15,6 +15,7 @@ properties:
       - enum:
           - qcom,eliza-inline-crypto-engine
           - qcom,glymur-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,ipq5210-inline-crypto-engine
           - qcom,ipq5424-inline-crypto-engine

-- 
2.56.1


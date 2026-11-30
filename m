Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046389;
	b=lgSpjqHRQHaqyvW51qeeqprNe27yzEhH3hWkQF9ARfC6FqaWsnCNYQoXTgK0iP9RFY/0
	 0j1eiMcfq0FUi+CWQHDteWT/YYBsiwxtaYQLUEpy7cGwod6yzAQdNViEtHAgVb37F58ui
	 qPIot3v9EzVbwOOq2r3B7raEI40Lqo80NyRutEZiqlrWi1yJooQoeESl/1OQ9DOpF8ci1
	 HGIooyHDSFupNvAba+sq0vqFPZeA0vjY4pWjLVshs3qyQ2cqhXHKTzTK4estT2tchMxg2
	 rFPD2iEQ+Cu/lhxFJxIjQt1dd+fsiZY3c4OlYpHKHtC7e/dhnM3kvuEX+PeqDjLAE9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
	b=Q5DENeMil4T2oIykH2v2vemqyc4oMUlfk3nX/5r8p5ekcChWYCNt43EIYi1+D3T8TMX4
	 HVDZ8hFIVPsaylg1L14dbtqVJphcsReWRV9ha25VcfK8Z/HUtQnWykPGXSBnN8buFZIAH
	 UHZmyF1VvjvjTfy8UZkMMlMaD6PHQh1clltd8QuLynTPApK+W+fyiXXwXchU2xUtaekpy
	 VfwifxX+mWK5V9netDbSSa2uOlqNWwLBrXRM1rO/6guEOP/8ZT7uVGx87loVjsc7ngPjY
	 /KqTYzn+qlQyOyfyhCRNAXrZVsvXpEFpt8zI6u1NtpyXtxHkpGWrt7hrlY1Zm3c9Ong==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QyYs7/zJ";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2616C606A68C
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 13:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2616C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyYs7/zJ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so95484885e9.1
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 05:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046387; x=1796651187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=QyYs7/zJHMyLQMp+LKAWIUiqwqm7YpQ3szrCbqcWdUeM3yMhQtrUQdGTIq1ys/QXlv
         xD5Wf41LHexgOtzDS0ty870ih8FRUFMGqmElqdXgRzhUq0TzCqo37UWPtLsnSTINibFz
         q4jbTEKqHXM6tPKN3Pm+M4Kg/yUTPwYnhdi6o1QzxL42SYMrJDAddYoyPJWbfgW2+yDX
         G4yREFcd0UruEPBX3T5gdDKijDbigNEYjW0LUDUfzaScJ6ZBEbREQfJ8GYEi/3MpICvb
         eJNlkgpdKrMEgcGHBMyhvxGnx0pFc6uv+F9jX55S3zraCX+lnU9pdvRPOkDpo9CETKsz
         DHJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046387; x=1796651187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=GF8qM8w91tt8a3CIrGEqNoebRvXE7Ce3cBTvn1xnjUDzkGGAzGWSlneS0EdrBoYoVl
         JQgnDTkZMWj/xQrEJR1qzs98fJBu9IHlEryZ833jRF3GVyhhUiutXQ0fR8s6xirtui0K
         rVgeo5C4wVz4ERVwoea4TK5GvDGhVugVpl9LA8Yncc2bDAllYXusT28GYpdGrN46yiIK
         cjyItVm8ALyiAk1ooI6e+h50YFmPOShvV3f3dcYO/Xar4C5z/8F6UVTLtqIA1N373W/D
         WtTdqkT+NfNyWlFFbGsNFJdUdGWWRKgZhLQ2DDilig5EbqOLCNOipiy6g57RA1LRJXx1
         IC3A==
X-Forwarded-Encrypted: i=1; AL+hErFaYpJui/m9fxDmXjOWKNdh+bqwqnc44adNwVth+awfURNs2YzKkuhqjQGrUZJo2T8iRuc297qXjd9W1aU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ETTaeBET2ZPD4bW2F+Jnuc9FmqkPcs15pECpyCs3B+UNTbZZZ
	/VBzG1saT1GuBSzlBRVkaJQztFM70KWNfhTxZHdQVZvEIpWpNUuBPq0b
X-Gm-Gg: AZFdTZfZ1bQgOWmR7Dd1oMB+kvedppCKKaSSRVHPRzf7pOHso3C4XSPWsdopMTlQ5tT
	Hm2tPAqXtYHAhjqjsKTNtcaTGsaodWWGf40fuc1Yk5G+9WP28jLnn0H/hM09e8Csk3rCq9F/ENc
	aSyjzTMMoamLbM8r9DUlW00KL5qf/JZibTsvZqsozVtTqBMKXVlUO5SyBAUHH+x9F654BITR10c
	XlDGC8tLhmwA7dK161zrwZOotCiWwkCKnGS7fJuqW7BPrS9OGzRZNxAV74j+yTLHsJHoqpkXUHi
	2F7YKxN6NKOASzifMcIMXgGl9fpqU3nv8EKLitVLQH2jKLBnMr4PndEUApmg3RA558A6BAkA5GW
	R5pRFrEA8G3yMzmzTVnuR8ZjWPnJHsyDKUDXj4+MaQ4nsGPhBM0LBjYBuJfa0oKhKkekQSeoaN+
	iSDZ+uzi4hfkFBVuaB3KXSOMp56+L7z6B/HlMtQVWppETtD5gyjnH3GMjWuII/TybWeyIXaJeEL
	GjjyWIczlTOzMyE+rv/LGEb1vVrmQWdCMX4/aBSAeeAr3bdyrl30VRYB5culHAqYEv/zYrj7f6G
	/WyVhj2b3xTz6RzjCgFLulTBBOnHMz3cvhZndw==
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr695890895e9.24.1796046387490;
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:15 +0000
Subject: [PATCH v4 01/12] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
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
Message-Id: <20261130-halliday-dts-v4-1-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TIEe9N/cyAzKgpuoZBtDZhrBfZnBIMsVZBId/jMf7sU=;
 b=rEZ5A5Jk5Y9C0QCucITkftTgHHuBiyDror+kWFc+JuROQgIjqiU2Tg8C1IW9iSHBqIcPc5aWs
 qJBrw/KbYMgAMRWpV7z1bXEpS+hLB9XOboXJ2MSae4WOU45Mb7gbYiG
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.55.0


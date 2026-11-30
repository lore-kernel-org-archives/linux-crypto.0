Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046424;
	b=cREmpb59tSCwq4OUGFfYMGZecvLYTM6v/7XAhblBvWcTjWYWFhx7ba1/FWSOxvkYFJPF
	 eOyw3/Af9kq8jqPiBWoo+OlBjEXaHaySkCeydpYSg1mEfilXetcKRUyJNFj/op7VIpNGq
	 LkFl6MbNomL/Yt70WEwIYUonu23GGPNjrr/lCwdx9ztyY38HNYonm4UXja9eaA4VH2Lpr
	 uvH9qO1FW2audn6uhyOE9Q+lM5HsEh3h/1gdO+W58+hi9a0NNK0/lu9v2golAz0VzfaeA
	 iFbZCVwwLjlPJsgiXeJLZNJ0OS9syaRIYxxT4NKZ6FYuRdRXCyvrEwriqDy7sWHBc3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
	b=NixapyEl3H07GfNLXqJ6F3iQ9FkdLRopSaNc3Nbu8dFE4nHq0kgeHBv/EDaiusoqx16g
	 iSFTf8kxwLMNMcHWyrw9DV1/nsVelzUo8e8qbfQmV6QrjJekJQQGf0+I4vKRIHXb299Kw
	 oqiKtnEqLuLo/WLBGH2EANmIOwKhO1qaGAQK7teor5Dohcrpdr6HJSyLqTpuP8PQkoIzC
	 cQ2AuXLJBwR5CN8pe5XCqGvDStMN1gfztIzxzrf2dCSPx3i4QF5JuwR01fS6AFIT9eeom
	 DBv7oVXniBNbjEMtl/tujatHzR//JU0nBBuvU4hVb/kRFZH134Wh1MKghIGDsz7sbtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMb4Y66x;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9E9606A339
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 13:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9E9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMb4Y66x
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491971ac844so9125708f8f.2
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 05:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046422; x=1796651222; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
        b=xMb4Y66xLaPkuKCKhkoUZbAZe5Cs6Ij+lVYSIyPeQ8/Y9GZaf8k/1lLC7BVbal/xbk
         fIp+cdtsgdQzF+82Jhern2dNVEudap6WUxbYqRvS8karjE8TCWcajg7BCY8svmM+Oqyv
         F5MWi/2r3BhmMSZM71HcXmxrnT62H2qtp2SlpB0s6W6QqbgDb+cH+wGi65UEGNS7miA3
         Xi4j3nxuJ3j9gGCBfbp7c/W5o6KAyHm82Zh8h6fo1lQB+OUp/m0yMth/5aKRQrDFYcsA
         vvDyYYMWZv/LfkTox5FiF5zr4G+PPlYGoLFKBdRlN5DXDF2DKfQJx5PzoqxVe7zowA5Y
         1Jqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046422; x=1796651222;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
        b=UuE3T2nJwd0d5tZL1STQDQ20I4kTeFG7J9otwTnO9p61L+cQr9bo8jiCYQSUPJdLdM
         Iepjwa3hWKK2VNfphKD9OdfD1w64TGG07bvpD4Jw9HzClmIxUDmXbxORYZIL7JdHVWHE
         7m4Z+WjD1KD2HnRpehprbfDbbUP1nUMBoZQ0W8O+VAuLavnPU2vWYO/WphZZZl8r78jb
         dr0RA4nSiROdlnKy6yJlKFvmz+lnsH6OZYwESc19pfA0gfJmlsFJw67bqNlTjA1M5dUh
         8hyU/1MV0BPqZbbK/1DxVwSkDD8MO4kE3/qyvIaDLnU+6K1c/LIluW+pqCqQkW1O3+Is
         g9BA==
X-Forwarded-Encrypted: i=1; AL+hErEczPmovOEhUpJ3XPlk58b30Uc8lboVFB88uy7EqRcZ3USYVb+kWt5Bgld12pFpggBbJb4geO6bru/0StE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+io1X75ecViPJAGs8tGatgngN0uNR71wu3YqdzzoYOYaZiztj4
	JnsXkL1mXl6xQFTzNZjhy+DJr55/PCHkeOWZrEBinBthNOQRPlDXzyKY
X-Gm-Gg: AZFdTZfiTZvPa3xR7CrOTH26SFEp8IOzvc5lUmgQyYu3OlgvF687noIlXzpFCr7c+Gs
	icySLhWR5xiQILzROcTPlQ73r6vmsJw90GjWoGaJVJs0LZ2cMcw4rjWhBwFaoNHaYk3HsAL0epn
	WCISWglm0bLsGM3eE6VBJEIQR/mAIrY0+25t4RCGMETC9+Lg/j0X5g1JH7zqcVo0QFoPPIap3aE
	tO1/sWtxeeEB9d7WC5r3eIhzRSNbl6yvRYLqx+t33SsBfAsDhQ98paqtT2Rk8agHkiDGN6KBdxr
	rL7FK2T8zCyv5T2uVs+OhR2vuvQNwoz063WKZ3v8wlraIYWID7AWKxmJvNBh2Ztc/F/rRc3xqg+
	7ITQXbpx+JVBA9+xpRWcG5IRXP3qa+7JpFFU/mGQYPkDKLJrBmJuHyWFbQDMujluQCVSVdJh91s
	W3knoV7u/YR9yjyrGpnZLEJAUqXUfvJUs41FOJ/3u+VeiwWzF8UDHSekxj2/XKduL+wJ8K3l5Ts
	laaVCJ0BOsD7753RO67Rx4SUY7hxRvSBUswgr+EflhFIpv+ZwQ2vhKQWVTpKtgSs1WGbZC+fLQj
	cmq8QOtBBLia3CkP1GxW9wK3fb1hhqIddUFzuA==
X-Received: by 2002:a05:6000:1847:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4c6e973cf96mr4639663f8f.35.1796046422399;
        Mon, 30 Nov 2026 05:47:02 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:01 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:23 +0000
Subject: [PATCH v4 09/12] dt-bindings: arm: qcom: Add Samsung Galaxy XR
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
Message-Id: <20261130-halliday-dts-v4-9-8bd36ef89b74@gmail.com>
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
 Stanislav Aleksandrov <lightofmysoul@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=2499;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TtiN7Msc7uTuW6T0CJzI0zGrguODTxw5QIVDsu3TZtw=;
 b=7vFKm49YG3kuRIU+c7x104hKR4ym0Mpd2VKg+GPGDnbFBN4NTwwN8fALzpTNqh3WlCfYOPYn7
 kw4MUx5XP2qCsWm2kaC+E0qjWFBBbPeTvEIuwSU02yxSCXMhuDcBo3r
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Samsung Galaxy XR headset, which is based on the Qualcomm
Halliday SoC (SXR2250P), and register the "halliday" codename in the
SoC naming convention schema.

The vendor firmware has separate device trees for rev22 and rev25.
Each gets its own compatible, with "samsung,xrvst2" as the common
fallback.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 Documentation/devicetree/bindings/arm/qcom.yaml     | 7 +++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f..9d392329d437 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:
diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a7157795870c..3817a52faba3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -107,6 +107,13 @@ properties:
               - qcom,glymur-sip-crd
           - const: qcom,glymur
 
+      - items:
+          - enum:
+              - samsung,xrvst2-rev22
+              - samsung,xrvst2-rev25
+          - const: samsung,xrvst2
+          - const: qcom,halliday
+
       - items:
           - enum:
               - 8dev,jalapeno

-- 
2.55.0


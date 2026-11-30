Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046411;
	b=NnvE6+kuBoLam/JOtT/YCruV5eMnKVujeOXY5yr4riQZhq0bilevdI8LgZrstjSQ5Sp2
	 QLavvoLxniF1Vt/SSU/Qu9vktxzQm7k0b0sPZmS4CfS09mcisuOhZckmT1QULmTRUV2y6
	 DwLyAnm1xvp9Tp3uCDwKZY0UmCi4ZIXG5xZKaAbEgDr+ERrTVz3WTa6+T1EmaHI+GQDUj
	 NBMhhZ3bJoh/8REGv7V/ExJf9LpuBuXo4LhPfz+aGVYnkt0eE4N5c8hKwkapxWn4aCAR+
	 rVD7VVn5RX6ckaqrxs6mF9NFxal+d7ci4l+ZGckm1aeYXmP1GojFWAmb/d4+1389dHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
	b=xDiny/jZjGfYtuaNvRjklDzAqI4GMFvK7rAGbJe5cGaEaGgomPqaT00vIgE+mpCi1iic
	 3dJOFmZXTYPcvEmLJAcOexD7Kyn49Kqj53uX43PUJSS/Wp6mCFB07fqVng36KAaVCOpS0
	 nt0INGXn26gcANLGQkKgp0VDSrL+bNqYBpbfA5b8lAgt9CSsAfH8l/fNiWa9ebjzS2NWW
	 X99Fuo+BQ2g8kK6w+0sPiQv3t+n/kdFSPLlH/00pdL7GeeB+8K7j01DLMy5QRcw8JeGk9
	 tEhPc+EMf/TgG+stMyFp6x/q50H0g93fG9BA1jzBZTw1RUfldiOTD/hl6eq8KUBNAmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQfBVZVu;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C945606A334
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 13:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C945606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQfBVZVu
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c84abcb549so376546f8f.1
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 05:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046410; x=1796651210; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=YQfBVZVueFSnsWJBDh8U8ta+qPnR3UvmUEfK5SgyWC1f37jwIncDEaSmnWhy/ZRuJC
         PFJLeigXJGHZEJWjXe6EAhg7+TMFSBxSMVqfuCO3JjGQK4ojc7q4uvkgZFtOZQpNjXqc
         COLnfQM4KOGFN7iz0uSNGnmzRDNRMDW/DIb5hhHgOFhO2aw1NY5QKYjBRhddXsYaJsjK
         CsF0VN5jDvOrJh8rqWlgPZVolPWQxZAcNN930SNDFq83YHQ4GYb1/neW6qxOzKz8td/Q
         IRb0mb3iqOUvUbudnBgaSfD6VyJtuvLECz1rz5806oi7vthewqUsxPgQ0aFrO9cq8kbZ
         ajyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046410; x=1796651210;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=Q7prRrXxLzjtADyRTQMuESZxnC8EIu/pZezMZcPoVc/EMpPcWwRo+gwY60kapbxVgI
         TVbyXXi7wricnh6gkSFDE+zzcPcsGjab/s7K8Y3c4oaG2N/xjaxtrjEbxIfGVN/VjtRS
         6j+xKfdlqHyMC8kmb2zDteK3HsSwOTUkV1wmXdEZIe4BI7fkABCZc2SyNrX4LIkBSmhi
         goHK5XygHIGw3rJee1pJNrDDEmmmsz3H96W3wKILNZjAQ8cBG0abcfNPHT3/CliDCG04
         diXOfANL5JR9q5mF5J5nQBqJNLt3zTGpNrUoCu39B90kHSnaXV7pbaJ4mfKNkC76QaIh
         NqxA==
X-Forwarded-Encrypted: i=1; AL+hErFPBxrutLLTjeO4vemOXmfkf6QoLc+ilGyMaHYmIcl0stMhgx32JKBQxhry/NDDihjVHZfPIJq4O/3EPLY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vQGx23ZObCtY6burTzntzpqnb/jGL5ppUE6HlNI0osMxgqWNW
	azE66fMwWwWcVPHLrhvsWxQNn71mxmtM0BGbLbZah32bc9yvz1w8C8mL
X-Gm-Gg: AZFdTZftQTCATAuaFEJXD0ucJ0J6dSvW8CAIM1321EQyD09A+V3n061DU12EIEnA48N
	7isIgq+SXO/hoXTaDNmyIbq5Gy6sdCusEGKP/5s+gQF1YpQe3j4tJ/CNku9rWykMiAJu92kBkgk
	pIp3/w4TVyHC6p+Hoeo+Ath7U153SKOInqVeT3AdPPwDyoAmUuMa5XHqaFsYweah8ub0zRwz/5d
	pVqoNlZ4CO+eC6YREYmvb5e5yhMQ4NsEzdX7WVhkM3HkIs9eq51F5GM+2a9SBLIIp5iTCfLqt7U
	mh73qssXC/zvjmxRO4vtBeGRC6xDSo/cku0aGdHKUh1E9z7ELIQfC2RJUg//JvZAu9YrndVe0wS
	tci3Gm1kg4UkXvoLvDWtuV87+4tpsu6IcGJbkj8utM3h1I+qW4jDTaOXfN4upWsy56Z3HuTZZCE
	Od8mph+mgn3QjWZe2IFx/2yvGFJGohdqy+4La7M+gCylk6yHl7s5Quie3raxt+EyKk2hMeIJTRn
	T9YtWseWVeRVwNqxjWqF7B3M2LoVeY3coKtVB5H3zNhW2ppvVQjawIpfk56XSjadhDwpixCdhtR
	wNu9Me703ZXOB8L6aiCIOCdvvAyBWZ2FTDgONg==
X-Received: by 2002:a5d:5f85:0:b0:4a7:1613:7206 with SMTP id ffacd0b85a97d-4abb57f7b6fmr66872525f8f.47.1796046409766;
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:20 +0000
Subject: [PATCH v4 06/12] dt-bindings: crypto: qcom,inline-crypto-engine:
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
Message-Id: <20261130-halliday-dts-v4-6-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=991;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=iODhhsd3yfvGtcciUvxgx8qkDXgsEtkBlczLh6ZRfrQ=;
 b=cT/P1iaEthC7UfC1kDW2iao8XKyMiFiO+fMhoZxscQCJIUi9pBWNMrNy2C1vNXDxFN1gkibev
 zzgwH9PSurcAKE1LME8v+eW/I8BXNCTcA0uCaRpbADv8a/OTj+tLlVA
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 23bf98c2b9fa..1512fd1d7471 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -14,6 +14,7 @@ properties:
     items:
       - enum:
           - qcom,eliza-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,kaanapali-inline-crypto-engine
           - qcom,maili-inline-crypto-engine

-- 
2.55.0


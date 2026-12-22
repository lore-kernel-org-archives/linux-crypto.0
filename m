Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911984;
	b=BNdkDJRzBJE5/gfIMTv/NQGsHVfXfz+Rm+7Vo0l+FjQb5PQEK2VDgWGid8z0iXqbbGON
	 ZSV4S0V+DLIqx2cLJ/r8PihT405lXwWDmv0KB5RXEy+4YeAigsjT9NQqN8LNktA2fYopK
	 4FpMMug+NK6wvb0n7J0L9LQ0joR4ek4PedtJZ9P/H/ucR+kY4wuWOVCt5USfZTmJ2yomn
	 F0OyIyNoK1S2Qvbb/AqM68afiEmsnfbUkRN35ih8ysaHk7AAGUDV0bW+UBDlQ+3An6phx
	 KA0iNvhR64rQ+L70egTn52WZm5yI9pL2GDaryvnp/tOwX3aa05fu/j3bnJ21iwkv6MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911984;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=A9ThKA3kA9Ygn/Plz9Qhm0CIl6Mwvgv9jUIgYzV8SlI=;
	b=1farSSg9BBvaBW7D5XcPILaw8Lh545udUcgqiU0ZGYQmfwCZODD+GNBXx0w59IU4y+1d
	 aaMpPajMecNNCaDCs4uezwkCMStQxqf7Ep1/Y3ElwYsqY4zp/lwDlfmhTJzK2z6axse58
	 OGEzzz2eC33uSIvn4xzkr/aQS0xmrNGLZz6b4B5t1g2WX04KiOfHQuiuUsRlEU2V2+fh+
	 TuiWXi4vzqWhzP/YO0NjK7yCU/QVi8hUZ4kRXHmuPtx++59ldMPwoR3RwckkcO/5HkDQC
	 RGRLqecTXTNvJqzTCosbL9q8CPnCeovm6sfmJAuTv66xhmyEUlXAmBqx7XN6vC5P3cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=KxRlmwpm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
Received: from sender-of-o52.zoho.in (sender-of-o52.zoho.in [103.117.158.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523C360A2611;
	Tue, 22 Dec 2026 03:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 523C360A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=KxRlmwpm
ARC-Seal: i=1; a=rsa-sha256; t=1797911927; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=RFpszBDFrnbFyKC6XG1CU1jzDjf/OiZ6bmP57+FRdn3XZ8b+A0UvcHfH00TiDs3kdx2EqYwOxuYxG3cwyLspdA42gbkDzAu5zb9Ssmv6IdYKTLq+tGuNMatL2vy/8Imz1ArIryAiP5dYCb0vA8rshj6vEFjQrjfuUm09YZp0QZs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911927; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=A9ThKA3kA9Ygn/Plz9Qhm0CIl6Mwvgv9jUIgYzV8SlI=; 
	b=SIZu0cCEkTZ6sfAVyCJmcXNhWH1Ho3NRS4mVZ9CcZGFSgbTd7BbvwH4+kr2V2N5zAURhVtP+slNphTm0nBtuRS4UkfRB/54TJ/EZdJDkSFOjbzNyEcW9K3BocoZZumSAS36aVUZ0QWERMEmndtLbCweGjy1sduoTiiMPLlaKamU=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=KxRlmwpm4T6SqS35BfpEVBN+xRlATFpoYVEyBraz6QW6Q7Fi7Wr5mfFGKhCmv0pmPiNSs7jpgpVd+tly7yhOaLfAJLw5sfVUY7sHll75ixsDymeJr35X9BfMFyUDN/qug05zp32rvPwkZ98/oJNx5tfNXL7kSwdSH+UEAAWuhRQ=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=A9ThKA3kA9Ygn/Plz9Qhm0CIl6Mwvgv9jUIgYzV8SlI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911925551781.8961253391153;
	Tue, 22 Dec 2026 09:28:45 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:16 +0000
Subject: [PATCH v4 16/21] dt-bindings: crypto: qcom-qce: Document the
 Camano crypto engine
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-16-69333fbc3230@inferno0230.in>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org, 
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
 linux-mmc@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the crypto engine on the Camano platform.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/crypto/qcom-qce.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
index 5a653757ee75..0fc467bd3e39 100644
--- a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
@@ -45,6 +45,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,camano-qce
               - qcom,eliza-qce
               - qcom,glymur-qce
               - qcom,kaanapali-qce

-- 
2.56.1


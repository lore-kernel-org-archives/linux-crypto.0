Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596812;
	b=ygCwbwgdddML5Tn66yJ9vYGjsvwGbtVKyVa8Hx5+v5WxEGAIfPjL65us8f6VwTVyQX96
	 PXCrh2hSqna6kt1MxNRbnHDhwNNicMTN9pz0Z1C/wSzsadorC8j3a7bn/wETTQ1FQ/2dU
	 p++zJ7/voQ+7l4PWQM1j5nH3uAWU6n/WvbPpsuAmgCdWFZ8aNJEklEzQWke4tXznYfiS9
	 z32FGuGZXKGPAnnGE/u0b0NI8vmd2W/MJ3XIQmJq/Sb/5VNmuGZIQ5/RaKNQDgOsfEqo+
	 ex5RUXJwI9nYZXTbjzLAEQWxTQflw/dGqle8GgXuJy0JK1P5Z37KoqccKq4VKvLL9/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596812;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=2x9G2PUn/apB9mj5u2GEsdZhUJezivTmrykcw6/suU0=;
	b=2fI6UUcw0pWQG5kNKdxdv5RX9LbocNmLArvZSgLBI1wJNLbPjNa6XtgYIPRtvXqxFsj4
	 bmM+opOAn/1E+3i7JnV51XBCwb9HVC7kzXQ9pASTYlSIPeLRRSgRLoQpVVARsDHPfOmF8
	 XWWve7E/ZuXhxSXwR7LhTZ2FFBPTfHrQ9rxszqnk0OoETYotcpFnDFgyMrMVUYuRqLFBh
	 lZX3aW8U7QWbTKp3t2ocG3sBbeGNMRO3jZa6NpVVQMAEarKa08005P4wuKFQxLbGEodwI
	 JuyfE9v9UhNHGpb0SfQRp2mE8pjrbrkyfibAaVhWENqCQPBY9hmu7c2J34K0/sVk2Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=bS8LyMJ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E07606C94C;
	Fri, 18 Dec 2026 12:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E07606C94C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=bS8LyMJ0
ARC-Seal: i=1; a=rsa-sha256; t=1797596748; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Dj8zwz/3aTvVLOb973zGUi6l7Jwe1QyI96L5n6vgLsaoKnhyrf3w686IyRF8NrYFLfPZD4xle3/WAsj0r8qz01Z5lqah3yACsyd7jmKiztuSpGmWNkb0LvL8vjiqrSXYfV0NBvogIZyVFtoVdJuKM3PrPoh/UiaiYShKljOf6Gw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596748; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=2x9G2PUn/apB9mj5u2GEsdZhUJezivTmrykcw6/suU0=; 
	b=G2SmW2c5p6OsJLjcU8rpHGwVIoZ0lDeVYOsa26UzYAGw+yRSOVErj3u7xHNT7c+fnv5eUg5mJ+zQzoSnTlYWQH5dX9Ffh+d08Wb+sFa0xVM3i1Skx80W2FXwiMxouTOwPHm+vnOw9PjMQ2oJtKbu7Agwq4JSQmZ0Geu0IiCdKIY=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=bS8LyMJ0bj06RGrsaWmUSrkSZsmHv4rqortFtxAL6Ic0BO+4exsvVtfGM6vAWUmZrDTbKm0DPJ/c14Hi5fbjf1Ze2wcXVQW2kjovJmmCImqEXhjV+ixi605KY63KH6avVVXa0pUWvC0NJWScF/J1A2gCwPNTN0fX3Wph2eQgjZk=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=2x9G2PUn/apB9mj5u2GEsdZhUJezivTmrykcw6/suU0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 17975967461903.4761811790776846;
	Fri, 18 Dec 2026 17:55:46 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:16 +0000
Subject: [PATCH v3 19/23] dt-bindings: interconnect: qcom-bwmon: Document
 Camano BWMONs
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-19-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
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
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document Camano BWMONs which has a BWMONv4 for CPU-LLCC and a BWMONv5 for
DDR-LLCC paths, same as SM8550.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
index 0f7f512fd66d..ad2527356165 100644
--- a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
+++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
@@ -25,6 +25,7 @@ properties:
       - const: qcom,msm8998-bwmon       # BWMON v4
       - items:
           - enum:
+              - qcom,camano-cpu-bwmon
               - qcom,eliza-cpu-bwmon
               - qcom,glymur-cpu-bwmon
               - qcom,hawi-cpu-bwmon
@@ -50,6 +51,7 @@ properties:
           - const: qcom,sdm845-bwmon    # BWMON v4, unified register space
       - items:
           - enum:
+              - qcom,camano-llcc-bwmon
               - qcom,eliza-llcc-bwmon
               - qcom,hawi-llcc-bwmon
               - qcom,milos-cpu-bwmon

-- 
2.56.1


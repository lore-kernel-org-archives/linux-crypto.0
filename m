Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246504;
	b=3RqMVGLoLlSOSlTdJ/0OR80OH4SpvztbedA/vOZHYah3DUNaMJWMXirNgylSDBowW89i
	 1Aek+70YJytopMOrYk9BuJgp+AMczdWxTDWz6Mc5mMiptT796WvSyhaoG7Y3ceJtSDENQ
	 psGA27gjXC1jOJaF/PABO5/elod9Au/WCdxwa5JXyjsbVidSbJqk7dV+eqGK+DF5xKTNs
	 0pagGg2rDm1GFBUCKeaLGiKbzNNaRBEPDwyaL+miK1HGrVP7wxwzZp4MZQiSqF2LSKzVY
	 NLt382WvoR2LoIsUNg614UFwaJUxeCbjbVkYli7RgZR0/7lpb3yj0HmHhu8ueKKLYCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246504;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=xHLzz08Ghu6i6ViFf4YeFmq1LCyBd5E2smiVDXuDgoA=;
	b=mid339Mjw8jUm+RY6TPgK0wRlDVDN2UdW33rBhD49jHDAHg1OPyHz3f/pID0t5s7YHHw
	 s14+P3SRw0gHXjcS9xmD26+MPLtTXfcIagaO7ah5/68sysTx9Eqs+utYEplxq1Di5zSms
	 QiS/AY1K/DLKiDkpikgQ+ajPJQsQA/tSJp+GLYQdQbc2325RKiTCq3EnIlgDVLD7XJqmt
	 64HmXmH0k+y9oDZKAkViAao53jBubtQPWdvGyCwu55K1v3+MuysQldY4NVubQvh0q/I5v
	 2NRM36kxlMwKfafn8rBc3XKuU2zOlKiKNH8PuVO+JQUOSzcZ5V4/1OAmQJ0uwAdz2CA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=RAcUdnJT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8A8606A687;
	Mon, 14 Dec 2026 11:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8A8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=RAcUdnJT
ARC-Seal: i=1; a=rsa-sha256; t=1797246403; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=SoSfncg7v778zA3NsipnB+HLBGU0havsIaxubbjDxf2UGiaz8EvQ/8B5Q5Wvp49Depac1HE7A8NA383xjX9i6YL0xg3jnNQc6GUU1VGzek76CyXyRJYC1BxX7dSMy0NFnTavyt9eLGSFypwj96cG7oaqaSzCZRQBxnkkFTPMH6I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246403; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=xHLzz08Ghu6i6ViFf4YeFmq1LCyBd5E2smiVDXuDgoA=; 
	b=CUmYspNhGP6Ny4tNIOOznKEyGoQX17sQoEvkcOR2ttczSZLfYnN53YcsDfYSuXZ/P4LFDj/fm3MLL67Zpvxji39Bh9Zzrm365/bBvnaRzXZH1UFPUK/VxFQqYMn77AjuGFtWjFNOa4njP0/dFjuFtVvZl+s7DK6cL8Xk2ZbHKk4=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=RAcUdnJTCiFia6KM5xLjOtB8u4dA+vQXTtwTt8mNW4U6azGkO/OHu9gHb8fYT3kBZ1Tx+y9811KPA88o43j8oXhfNCkUrFbX6IWRCXgd6kmIOd226LP8GXYAVMCeKX3Fk6nO6MhR3FAfItSeSwNUst4LG4ptpN1vGa3KCjjIlz8=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=xHLzz08Ghu6i6ViFf4YeFmq1LCyBd5E2smiVDXuDgoA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246401851916.6936297535246;
	Mon, 14 Dec 2026 16:36:41 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:25 +0000
Subject: [PATCH v2 07/22] dt-bindings: nvmem: qfprom: Add Camano compatible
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-7-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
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
 linux-mmc@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document compatible string for the QFPROM on Camano platform.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
index 864291025564..ad71e0061a03 100644
--- a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
+++ b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
@@ -19,6 +19,7 @@ properties:
       - enum:
           - qcom,apq8064-qfprom
           - qcom,apq8084-qfprom
+          - qcom,camano-qfprom
           - qcom,glymur-qfprom
           - qcom,hawi-qfprom
           - qcom,ipq5018-qfprom

-- 
2.56.1


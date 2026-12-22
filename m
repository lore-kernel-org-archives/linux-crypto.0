Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911974;
	b=FsBUiy5Nt9oWkpOgcPPOa37ytxUqkd+JZKIXM1RIizjwGH2GjiXjJaA7G+6QFb3sNEAT
	 8cMAYFPOFU/82oKeBy8FRekt1cmkURrexPTxnBLLq9F0HnKdyjb/4T0baj8wnU/M5Hvo5
	 qBwgzRedOagM6MfFxfsLJDaZJs4oZz/0joEZRdwUMvnJiQodPsd5fKJEaApl0fvIYWJX0
	 b4FYdmYmA5BAmlLl9a/zGQU7RGLeYanEfkvDbzULL7O2/jPXa+j4dvrrsh1BysZi3RXEo
	 d+ktDPw47fMgHWKe4CLQgkjSPs3hvgEB6fyP+etlphJZxgXEJMxZ15BUJT7M0+l/vsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911974;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=BH8m5AIAbl8udwnhNhnq8BMv4yIKuc1c/nfGLLNmnlg=;
	b=ZPQ6kxP1ASlEOCoPfoDRsBp/jz0b+Bq8FkBUtiDX8JYnYPQ8b1q2QwuW/1GUtJbd+SH5
	 z/+M4TYQu0NvoM1C69gwDS8INVXldb3jBc9cdTUsrkUUJhevmIyx+95IYVG2DAbHM/lbA
	 msdelTSGLRACh+8P524G68tnlJYkq+sf71EKEu1L1dwx4Us0EsByUEHFT4IOBODGWwTS6
	 CbKiLveVM1dPW5sGSjqpZz0Y6YMLN/IXXFLaSxd0RujH7z17X5XXFNnLieU6QMADwGX5z
	 AaqPyznuqdGBxzRFriePWarkcuN7j+MXDC+ZUJHkVYG/Gm48Dt78xtH3W0X8Q3g2WMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b="LvF/LOLJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F94606A336;
	Tue, 22 Dec 2026 03:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F94606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=LvF/LOLJ
ARC-Seal: i=1; a=rsa-sha256; t=1797911901; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=GtNq+4yc4/oGB33AIqa/GgaI/s94sETThJo62dzXFZdxRh3vuTawRRNUQx9/gWqb9meobUTTuCoNX9sLL6lmX5KVJv+u+UW6M07xfl7zmTvKtZSp/hthq+HOgPLrKVpe7TZ1pUDGr2YYUI4fW/Yap2+0xlGgmvcc7DoR6Td9xLk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911901; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=BH8m5AIAbl8udwnhNhnq8BMv4yIKuc1c/nfGLLNmnlg=; 
	b=JuGvLWL3j5CLHTJg/AFY4+DF/FxocW6BTxZwSjSZSm6p0HMpEgABc3hGWZarIe9hmPZ8uY30R5gx2NMGD6+Ij0eC61zdi/Mkb/8hCtzuD/toVLOfYUnuY0p7eLJ3qZ0/WHzvECKoHYTAasvjVgItSRr401d7FHsDgxCZluk+F2o=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=LvF/LOLJ8B7qk75ptUGy7RO/f9FqNIG4lqOAXsNENNWGhXQbdNpd+DdTLjduzt4UtwWy7stHG7Ok3B0xOciV5DJYvMcdoCWt0IFRt2WA4zkyeObHvacgOzZswzrZiVmdQuEKXYjR+w7kd8KqbHjvlFB/lvJyAtMmX5L+QRy7iPU=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=BH8m5AIAbl8udwnhNhnq8BMv4yIKuc1c/nfGLLNmnlg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911900308841.3686799093442;
	Tue, 22 Dec 2026 09:28:20 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:02 +0000
Subject: [PATCH v4 02/21] soc: qcom: pd-mapper: Add support for Camano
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-2-69333fbc3230@inferno0230.in>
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
 linux-mmc@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Andrei-Lucian Bogza <andreilucianbogza@gmail.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add support for the Qualcomm Camano SoC to the protection domain mapper.

It has the same exact protection domain configuration as SM8550 SoC,
so reuse that.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 9e2e7c8cf943..b8027c92ddc1 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -650,6 +650,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,apq8084", .data = NULL, },
 	{ .compatible = "qcom,eliza", .data = sm8550_domains, },
 	{ .compatible = "qcom,apq8096", .data = msm8996_domains, },
+	{ .compatible = "qcom,camano", .data = sm8550_domains, },
 	{ .compatible = "qcom,glymur", .data = glymur_domains, },
 	{ .compatible = "qcom,hawi", .data = kaanapali_domains, },
 	{ .compatible = "qcom,kaanapali", .data = kaanapali_domains, },

-- 
2.56.1


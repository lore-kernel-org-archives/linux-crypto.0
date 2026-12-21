Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826990;
	b=HucQIRgOmq0DnWZg6h+G9qX3+fug3lSuRAJAK65AMgeAqZaYNJvr0SayFpl5C/kjPKYm
	 IRkrqIlGgYxK8r7rBgV+flbwuXWMY4YYX++2GcNx7htiF/eCu5PQLKz7xzv8xoruZw1rD
	 xBJ5+XXTvAseP+oFeKsUmNlkdGD5YGB4RaAarm73rUTXC5aL1XnEmD97/1PPfR5V2NqNu
	 27Omz/KTKH+W2o95VEdbxCCaBL+nQdfnCA+ig/F1Yd/5VV0dfNRgRupGfaDCvUzSy/bXv
	 z2ou99yx1u0dQ5ABu7a0n6i6IMN8QxzCE/dT4LH5Mq5/uyjRpxeOsyrpbAs9ShbCV4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
	b=4voshtR4p/kUW3yYlRyc/anehHvXQoh1/kXWhsXyWkCfN9BnPjg5cmMi8QImtzTGVfKJ
	 oZRcBF1cxt0TKanFSYMa4hqA5Gu5zHWsp/1iG9uHnf8GEzS8wsEYJ8CJDENwLqtywbgWx
	 pmZmVrcFQcfrXJzYpKh/9VGsffi6LndVGS+ogONjHtWmK5b+QIPfLFAWmlEwikQoomj1u
	 I8elo30hUIDrbJxIqaONqlTGBiAw7vwnDDYRDryKmuvEENL0a/WWqMtbavheTCKg9IlF8
	 jSf6lSUEwHaQ8EEGQjLI9VbkhaJDybmQuqiANv42kBbhEP7+ym/myFQ/Hu6qYzSuEcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="swQE/qrw";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09F0606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 04:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C09F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=swQE/qrw
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so9763563eec.0
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 20:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797826989; x=1798431789; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=swQE/qrw0EOXUStq30ePXzwrGVl+ylcF6qkUXXuMtEZUf69mjGlxpE5/DwGyAcTFMG
         qrXu1HjOtrmuSOSwoSQvPnDU34RjcD3jq8HBunJ2lG3+nlPiEteRfCeeQUj8nrynsWqv
         4eOwyHDK3+2KgKtlWcStwb8JfWFudym41obuaW9lEBV0FilmoNxoVz3UG3c/KRGG6et+
         pxhu1HHuJFnLW5t6eTo+q/CWZxurAM1oJ62lohmH6ajniC2cnq8/narFNnW3VRwhKIhm
         CNjcxp+xZIn4Y/O3C2nZNK991NaPIA4q/wnm2ixkbcae6THZWkXkRUO3fR7uW+4wkATA
         eTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826989; x=1798431789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=mWScpBu+8zURy2+6LL5piJcqNUL1w22l9A5cd3BILUGVtO8bm+lX4WlHfPvjruGeml
         sBgkGR5Q6vx3aySie25zhf2ysLFgcFVk1SmmjaOBBOPXKABDPbiV7YqpXgkA53SY497G
         8jbnisEkOnwI3f72rPRP+ftcFhACN507Ov+uUn3/Vgog/k3z+YFwH5+DNEO9s5tLyxgU
         +GH8Yj3ec5aZT2P8gXstKYyW6MCJEIByymDRPeq1gdWzLaeXwf2CusLFexU4VaDSCcq2
         v89t8F5l37g8o2IZpSK4WWMmn3tOB4ZA1k3TJg8BtC98aRrqBswdngl60ec23ES4YBMG
         PHsg==
X-Forwarded-Encrypted: i=1; AL+hErGuntCjBBqwBhvr/YVxTVNi5PwGFZHAnUoo9EUmsTEZTTiTVQZ83bYRopEEnXSO+6slfCEsUNTTUmZqNzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDxHWLataz9KZlIuQAooNM+I3iOGRxCbMlLdBYHrxtdFcPuxuu
	/kfpaUE8w7olxjsxSOF7DNEMRcMwJONz7Ymn+iPC3/+Ic+TOHdigQZDhyRUeQFA1p6Y=
X-Gm-Gg: AZFdTZe4zn4HIhHl3qUnPB7WOCdJmg97TvyrY2aGEvMH00YmHqS9ObhY3gYVPr+7tIV
	I4zGQLbYJzP+hC0L8Ti/Q6i24A3AaS7faDI4rXqB67XWAnAOtLQVz99dWyZC9M/XtxL505b8cxk
	4LzRx4M//NFfBjfXR8RZrTtdySngP7+QkW6lrL3e5+7UrtsWQrBLvW5zCvNV56pl7BTZZyn4qhT
	pSvjEy38vXFMqjHlbDggj7vIdyNLl/OrqQ9+JGSPS9j7N1RKK40wSKsEx9sP+7/gxOiV4OKthUy
	kz0bMMeXGvMxvHNtT69bp7ZqAYALAaYwIIctMtnGO1ZQgRAFW+CLkLVXx4Xn5kS2lvEXCAFHzYl
	8KlhaDgHnlQeZ3fh/fbe11CSY7pE4vfW3EL3S3D7GaOXAAofT1uVC9FtflKqwpKYtWyfFTvSZbG
	iQVaQO5eXwDGO59xMWOPpnNlJG2RsiQoXwJySCE8jNqg7Rqv6MR5GGzURj9Zr8z5TcdA9FW05Z7
	2BzZ0JJA7TLshbe2bOvvk1G1chK2aFn7tkTrXIkSl0ySieWGuU0yqg4H9EeABaIw4O0ir0LDpPQ
	eijbWljd++tS5QQ6X1Y+gBkmit8sB3dEYOo7tjHKhseflpEy1B0=
X-Received: by 2002:a05:7300:6da6:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38ab1936342mr5068018eec.9.1797826988431;
        Sun, 20 Dec 2026 20:23:08 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20587670eec.17.2026.12.20.20.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:23:07 -0800 (PST)
Date: Mon, 21 Dec 2026 09:53:05 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>

On 18-12-26, 12:25, Aditya Choudhury wrote:
> Document the CPUFREQ Hardware on the Camano SoC.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh

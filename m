Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269870;
	b=eltr2wIoALtIg4Na6A0ZT+7/hH6Juf9fRKG0ulSWKudnx3s5PISMHGEX5/nrYBB4wPy0
	 Bnx4VSug/zAXGgo650VTqefJOrDAxgwICa8isolr6eIAgLb45EsXjo9DkPb4FJC2fHtFZ
	 Buf06fkUognwbhxVdnnZPzdluZI4PGM3R+oYKsD8XD1dlbfnEt9c0BxieJeKKJbiZK1s5
	 QELIHutEWYaHXhNHnKeA+TXSx/uVmauNRQwxgl8VmwCzNJQQh1xOf3hLfvdP/i6MKYcgy
	 FAY2ckiYLWphkUsyuhZH7j7mTkhhS3dOHm/mzOXTIzdmfakSulkEGUMP7YjveLZ+o/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269870;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=YMOelogsz68v54ZstKi8WVZwFy3Y1VVq9KaAhFCPnCE=;
	b=N6EpY9E6g0l7crFWon4ZHuqije88GaZ82Zozx3ooOorpNmyZzX3FDAfc6yE5M/OxQDF+
	 E0SDkdZPgi1LTkTzHOFBpFkxAfdjOOInbJgzG6AD3fR9GS0aYQygKGfzoJZLqX1RY7HfL
	 r8eeT7Hbl+d1LAJ97Gu1F/Ug/hAooY/2GxscB9wGCownrBYLhizYccOpj13m9hhtscNMU
	 IA4JRa84Zwf26OKTYebdzbjmiR3TlwJNDpervNnfW+SaFFtDUAXESvHAJ8XklDDbVO7Sw
	 7OOA+pTEUpCxYOf91x7ZlR5lRzk8BtqUuHvIBtYhaonujYDYn3HPpe3XuNsygEqZqFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E856D606A322;
	Thu,  3 Dec 2026 03:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E856D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAC3wJEm5xBrlMxFAg--.1928S2;
	Thu, 03 Dec 2026 11:51:02 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Horia =?utf-8?q?Geant=C4=83?= <horia.geanta@nxp.com>,
	Pankaj Gupta <pankaj.gupta@nxp.com>,
	Gaurav Jain <gaurav.jain@nxp.com>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: caam: depopulate job rings on populate failure
Date: Thu,  3 Dec 2026 11:51:00 +0800
Message-ID: <20261203035100.65851-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <akd9affKSWuznl0U@gondor.apana.org.au>
References: <20260616005239.6655-1-pengpeng@iscas.ac.cn> <akd9affKSWuznl0U@gondor.apana.org.au>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:rQCowAC3wJEm5xBrlMxFAg--.1928S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYs7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7AKxVWUAVWUtwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8Jw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcS
	sGvfC2KfnxnUUI43ZEXa7VUbjQ6JUUUUU==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Herbert,

I was looking at the fact that devm_of_platform_populate() only adds
its release action on success. That alone doesn't establish that a
failed call left any job rings behind. The devres allocation can fail
before population starts, and of_platform_bus_create() returns zero
when it can't create a platform device.

I don't see a CAAM-specific failure that needs this unwind. Please
drop the driver change.

Thanks,
Pengpeng


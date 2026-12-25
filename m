Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171758;
	b=c/OGxhvmCzJxiraB+0rGe5UOYZcKb66BNMV/AkcSD4gmeQN9JDquC/4Jvr6iQZWMqklY
	 xOYcDZKj8yArFXh4j6hNft/JCD5ia4SX8hVV9OG/vyllDJ4Jl3xpY6mQR9ZIdBbbhZ8kO
	 N7qZY5oKANN9NWI9IK+PGHWENz56ojySknve29uwk0jk52JBzRZGSfYC3ahS+ljp+cB4f
	 COQQfljLbXSx0jB+u2wFuDiXOC4exgt87E/OAB+2cMFU03Y+ge3L1UQKLH5x+kBBuQkig
	 WoQBSmZ5Q3lxkwBo96YdLMazsxulNenzd2VqEkvKrC5DsiUgojbuA6L+/JuR4iEjGuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171758;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=qbyMlT3x+7SIDQhr/t7OvA0Lo12JdYZ4PAdgzYcMmu8=;
	b=WBFAilGMu5qMBecL3uWl6iyBwcd4MSUczBuHWsAMttIMcC2HF2zPlWjmltGkxsHjiO+C
	 5gFfHba+iuR2rbMW6rqOzLTFdcMEejIDtN0WN1mNQt2AQNDOurfxlN4vHpim2YXPx2rR6
	 t5/pAgF6WMej5D5t5UHu5vIRNOjWLqhhDfhiw54yV7ka/yLBPiKzqlQHsyGNoEBwJsvVa
	 XQOopRlbChrWqVq/MRgccr7B6LzZ5C/S+mgq9klTSscbFfq5D3bEEKggWyAv6h2gysd4p
	 FF+105GeIaXw2at8VZD6rWc6trK4yoVWR4q3X07JbATyeQayhBWOSAD1WfmjpXaqixA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=YmBH8Rkg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845B2606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 04:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 845B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=YmBH8Rkg
ARC-Seal: i=1; a=rsa-sha256; t=1798171737; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=lwrTh0995of4XktByVSdiYZm7RlJlKzuLOvK54wKTzKVWxb8Lj8nxe4HlmX/FQ0sieHqsWmgyf7iwmoACLO9SL3aZSBn7iLk74OGCUvJM//wCGzjazx2XYnzArFQZkycgA+LysiZwEg2ZPMuDYDantQraxjWNEdp5MMtvnOeg6U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798171737; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=qbyMlT3x+7SIDQhr/t7OvA0Lo12JdYZ4PAdgzYcMmu8=; 
	b=Ng/DoBDSihw1YI1li9xz0VlcggDfHZP6jacwgWvKL2Twhg0Vwy/5Lb8zx+XqWszmTkhrsWaqT9hSoFAh2KQMUymmtT5s46W+FnAJAowQ5tj2Tzues+lvSP8IGzjPY88rTZZ1kGXPIkYRKv61h0yo6aqVplAUnKq6+A7gZNldx7Y=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=YmBH8RkgAl+ntpH13nrNJhzs86yK0BhXOxnzHu5JwGqszcyefCGTXHRPW3mG/G2+cL5ZAk3vPl27C/mTw9CU+OMbTQ5xNNdWcjUfFIXqXrhAqOy9piZDM5VfY4+g7VCNPVCOddMidGh2gzwuh3+tgVF5blUT9D9wRZ5rG8DXszc=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=qbyMlT3x+7SIDQhr/t7OvA0Lo12JdYZ4PAdgzYcMmu8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798171735050196.87854996246858;
	Thu, 24 Dec 2026 20:08:55 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>
Subject: Re: [PATCH 2/6] crypto: ecb - Convert from lskcipher back to skcipher
Date: Thu, 24 Dec 2026 20:08:46 -0800
Message-ID: <20261225040850.29649-2-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223230218.34649-3-ebiggers@kernel.org>
References: <20261223230218.34649-1-ebiggers@kernel.org> <20261223230218.34649-3-ebiggers@kernel.org>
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
X-ZohoMailClient: External

On Wed, Dec 23, 2026 at 03:02:14PM -0800, Eric Biggers wrote:
> That is,
> revert the changes to ecb.c from commit 32a8dc4afcfb ("crypto: ecb -
> Convert from skcipher to lskcipher") and commit 0ae4dcc1ebf6 ("crypto:
> skcipher - Add internal state support").

This revert looks clean as well.

Reviewed-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com> # arm64

Thanks
Laveesh

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171767;
	b=QdNFjcaKwcvZ/g8j2CsNYtb3pm/+8fRq0sQlXQkrOPplpKLvdtQuuuwCWbBV+Yfp64Gg
	 ib6StU1h4fwbZSAeUGo/gBgOnhjuUEyMTcvELHwYGv3l4j1zGdjxcXMRUg4eyADVn9Ael
	 2zVBm8rzBa5rmJHxRY97BFFb2lLi3mUxyCCEB5HS3/kfaJZMmWQiBRHX4uRxe4eDWBRx2
	 y4f+wGOlBi6C1jmmYlVHmjBBQvqNKsfdNkd73hrtrNBsMOgujmh91c3qXLMvFJF/XCZr+
	 opaaZucq9IPUfVI1T3Wcbqfa6sWsn634/RIGY/kPvPlA20ogtBEoSFw6tSRME4ezbEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171767;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=LDif7PpyzmGK+AeP3Q0+PbehhMZzV9ngw3iZeaT4PMc=;
	b=zdSGSDwmhXfyijE+0Ee9IrOel2fDarr7pJQM8JZQxYq3oAk1NND7W/pq9gFQDHUJ7Krj
	 K3cGj1Lo2YxIBB4j35O+fKauIHwR+iGg+Tb3q7M1nvXkF9i+5nUzI9wyc74QF2NzFU/uO
	 HwTcyORUeR986hpErw1CT7iYE7kosHh7DcWq0ZQlmUXbCId4ej3JgiOaX3Q6i4Tk3nqYw
	 yFrbwQpVLv5HmsSLzx5L44GqZmtc+K8pU3xHp1LZHsk9zc5hRIPzFZ8mlhQAWG3eN5qpK
	 0yRh+CyFHJDKNtb9T9uMTH66AvobjaR8udK7kWX5T/jbrFo0fqxpPIHjayn2DoBLYXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=YBPI5lcK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4F2606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 04:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=YBPI5lcK
ARC-Seal: i=1; a=rsa-sha256; t=1798171738; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=HLn3vd1+laa69n5lHoPwB/I7yWYCuY1Xpeq66hbdm8WwE4gG4SVURzkZIBQ8iZiWjOpB6xg+1os6hVjQ7GyRlDxcBwqNj7zUEU5yihxcwrnxGF7l5/BkleLxK3OinxwTkD9vbH/5yHddagC/mTCK/L5PTpmE5d6/c5gPDm3bRP8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798171738; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=LDif7PpyzmGK+AeP3Q0+PbehhMZzV9ngw3iZeaT4PMc=; 
	b=l+cfg3FoZYvGkk5qgSeu8KuBXaWtqpXmSwpCp37lWQm+hMMX8R1LhqUnyhvZ/2pllYlcsSVcJj8kSvHGt54PpZkWMW9NuhUvSp5RUt+KDIdx8upH5LDpVHWo4vGT3wa7WgLiwP24B4j+CX5fTusyFYQlVIXDQWkuEUAZZk6JqPA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=YBPI5lcKhDlCmhvNLgXx7n/k+RuVfKOjB7LEMGYbSPUv7tRKLb4eI2wPCgDObu9BAzOwVRGgohP0EGZHi7sqYxgFlAyuw0wdMjhwc3es0LFgaRlAoigX+B8qVx+bY3bOuwh0/i2akC/FAcDHEI3OziB1n0wHz+fE04N3TI881Q8=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=LDif7PpyzmGK+AeP3Q0+PbehhMZzV9ngw3iZeaT4PMc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798171735594800.910499852616;
	Thu, 24 Dec 2026 20:08:55 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>
Subject: Re: [PATCH 3/6] crypto: skcipher - Remove lskcipher
Date: Thu, 24 Dec 2026 20:08:47 -0800
Message-ID: <20261225040850.29649-3-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223230218.34649-4-ebiggers@kernel.org>
References: <20261223230218.34649-1-ebiggers@kernel.org> <20261223230218.34649-4-ebiggers@kernel.org>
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

On Wed, Dec 23, 2026 at 03:02:15PM -0800, Eric Biggers wrote:
> With no remaining users or implementations, remove the lskcipher API,
> algorithm type, and skcipher-to-lskcipher adapter.

I found no lskcipher users left in mainline or linux-next. This cleanup
looks good.

Reviewed-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com> # arm64

Thanks
Laveesh

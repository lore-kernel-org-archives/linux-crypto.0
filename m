Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796224030;
	b=xDZBLOYu6i3QYZlsP693gVwAA1+0d47RhuknCOU+pwams6fDE5sniSwsyWrwbgZBsuLi
	 9+Z/Utayk8z/OLb9qgHuTdrpfWZDsgePooKNPqQ022HGumz22/5d1rgO+MfOFxQoUgaon
	 hjaHnISVrcVoTM//QVhh9GgFhjKKGC+9vLTs7EHBu9yWwp459duQUc17HBQnYr3H6vDzh
	 Eas3qLi252dp1Z4Aw/PnHV5LRSzDpryq8At8kkr7a5vcEqtpd7cOYqAkB4kxkDE9FihNJ
	 nOn85kvvl26jsPSOyReWLYy8/oo+e6vWRSHD4xSt4Jc6sn7598s0bMkMoWXXUTLR2EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224030;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=INlHcyI+xGHB3aoRxk3NeMphiB2ZRQb5ZMisyppomXQ=;
	b=0KKBLK8xPM3YLn1wJwBqZVJyCMdeYMXl4rUnd/QQfK0EkS8oEuchyDpi5DhFB9yzin0i
	 fh7XLYPz94lIKbyi0d6R3Bb6GMaU5e+2NHmin5JPcxm7S39TH9IwJtS/P6n039tPviHz/
	 XbEiAixzjMLnPHf4b96qKqulislTvSzm5JJgMiW9iWphW2C8bTx/seVcygjfvGB2PKQes
	 Nf1UhcwbU/b70T4nD7JksY2eB3AKn6o8csl81tD2R1z038LawRZLDjJix+5NcCmuKTYq7
	 QwoTPP7KPxkPNyJDW/psOZcoenmyNbmpaNu2cpOGy7xOcKIfhuQmL943IuYgBVqP+aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=CLTx0fh+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F93B606A323
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 15:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F93B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=CLTx0fh+
ARC-Seal: i=1; a=rsa-sha256; t=1796224019; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=StCENUqkXU1yp7jR0IeggQRsBgW5XNGiMTj1jhDITShMSNYwFLMR4bIL23Ip1LjEhOQqmEnGxAa/Bu7Wv4pIuQ5m3fSJSqhanT06ftjAKNry66MzQM7SiN6TC7FecT+lUrm2r87Qn2i87SGe5ZRJvQppLIxLZ+reppTvQF+q/0g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796224019; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=INlHcyI+xGHB3aoRxk3NeMphiB2ZRQb5ZMisyppomXQ=; 
	b=YRAWMHpXImljpBzJHm+nhuz1SxC0oMyb1dVr/MCUWT0O8CXB6GUrpsFJPTVMRB5zGdlQpMZLmkFTfEsCfONLMt3m7kJ62IrVrzQJFYFzqRYee3WA2UNFLJKQTUvzVsSdWwSoszHU1P2B0+a3kkrkPvxBaJJKqGzQjR1BTY8/A6Y=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=CLTx0fh+viTyijzlqdboqC2ZlqSpFxouNMjJ3bNu435wa5DBcxcef4V1wkFwQw5ZHmzaIUhyn6pL9AVWcqZrn+iVzT/pyB1acA980lEQzl64k4OcWL/YctaicNstP4GvPIjdCHj2NdtyfkTkB6g4ULfQA44a7Si+ioLThiW53iw=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=INlHcyI+xGHB3aoRxk3NeMphiB2ZRQb5ZMisyppomXQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796224017169650.0238518542589;
	Wed, 2 Dec 2026 07:06:57 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: adiantum - Use the AES library
Date: Wed,  2 Dec 2026 07:06:52 -0800
Message-ID: <20261202150652.49776-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202021519.GA2427638@google.com>
References: <20261202021519.GA2427638@google.com>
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

On Wed, Dec 02, 2026 at 02:15:19AM +0000, Eric Biggers wrote:
> Sure, it's just hard to keep track of what needs CRYPTO_INTERNAL and
> what doesn't.  It's removed in your patch anyway, so I don't think a new
> version of this one is needed.

Yes it is a minor nit and I agree not worth sending
a new version for it.

I tested this patch as part of my patch as well and I didn't find
any issue with it. Overall, this looks good.

Reviewed-by: Laveesh Bansal <laveeshb@laveeshbansal.com>

Thanks
Laveesh

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796112729;
	b=XPB3yJDk6AA+WReDhgHM3rFyZ3wwvCE0S9enG1xFioAExOMuG8zGZR6ECet8h6jZoZiQ
	 loRyoIVoUtdE6U9DSIHAcvF1aq5xrU55T5rIJRgJeYlDeCdx/RrkMJVdWzO8Sz9FzC4ij
	 MnRMKFKoj/buJ30UEB2dhBzyNU4nkOzdRrPwBEq/lIlN8FvXXlWRSUXHnDZm1i6on4wO2
	 xbVhk9B6Q2t6rtFq+cpT2Nl29sHGTcP4KPJha6tISo2885a75SuEdNmZaGHhV8Uyg08Jb
	 f/pu4t4xM8UIzcAIOIFU8fI0jJS+KH3RIY+SByu4BVWoaA00hT4fA1o67CCughKm80A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112729;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=69dzCWJS/5ieJubKQsOdO10r478gZbfUpdSzz32xnlk=;
	b=ULzloMVKzeilz0i7bYVt09fvemgBAvgAjJcikjURpv8QzedL86gYpCYXYRY7JNR6ck72
	 k8yLVWhp+5T/Fv5RE12rLApjQPCmTRItZKiFBcfi2YIxZEfmgX2PL+6gU7mwrQTw93CTd
	 Y5eO50+dC7/0B0VexZE8YnB1mqOJ4ApMdOQzfvorDXzkvBKFAs8P/6KA0y+Nsw1kGJETE
	 M3W3AAhs2U4xT7YVpVg66MhXIG65vevHGZSsdpr45Df4dKve88ZPCj+ot6vYuDZEGNTLt
	 xVxhFN57klNVNAMJKHEDU4oxLjLQazHW+dT9PPxmNarJdPE/gXoqzJwQpVGj8OAHSaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=OqlvMeoN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B939606A31A;
	Tue,  1 Dec 2026 08:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B939606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=OqlvMeoN
ARC-Seal: i=1; a=rsa-sha256; t=1796112722; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=HKVmfQWjvqhDo4ZgQm0tAlXfokny6tA1CzX0I60KC2Rv9ecxFPpxwlagQabkgzIw77AvxbZBK8uI1f7hmSFx1Ww2S37bDQfpEF00YhBQqwbSa25JuslccYOf6qa30GaspL4kokeuvN8lscRxc1nIJEtv4GFgxv7XfBVdNUZocjQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796112722; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=69dzCWJS/5ieJubKQsOdO10r478gZbfUpdSzz32xnlk=; 
	b=e2CZfg7/I51y72UvpkvjMvHh4Ch7cCjLvq3p3i59JTrfseWCIAyeIOAJ0kxbekf4bh+KJcMj3XuVDI0zUFfV7LRz4VUOZdaXwYP2WKTUyGF+ResJy59Kv7KagNwhk0b1sHZAxRQ74yiYl6vUnfI44UQW9Q4yQOmr9L46pm0VeqU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=OqlvMeoNqp0R1LSrjk+0vXYTgDasJ371vqptG+XTS8DbKJkJpsVPbOCL7ZgErO8VJfnj3StkTV9p4I7I+S3zslisw8wC9uUGG7RGe9oAI+pLCf2S1WOr3G2srUq+HIvoRpp6HJK73ALr984d0/WcFnfwMbYlzcBPn9Z4BrmLfHo=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=69dzCWJS/5ieJubKQsOdO10r478gZbfUpdSzz32xnlk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796112720726683.005039992698;
	Tue, 1 Dec 2026 00:12:00 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] crypto: adiantum - Use the ChaCha library
Date: Tue,  1 Dec 2026 00:11:43 -0800
Message-ID: <20261201081143.56617-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201051752.GB7060@sol>
References: <20261201051752.GB7060@sol>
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

Hey Eric

Thanks for the review. I have addressed all your comments in v3.
https://lore.kernel.org/all/20261201080825.56171-1-laveeshb@laveeshbansal.com/

Thanks
Laveesh

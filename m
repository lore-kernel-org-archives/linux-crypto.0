Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171783;
	b=AT+Dg3bnnkJ6gnttWog0WxatlEYeNIyKYuxXhhK/C466u7T3d1xel5iEHxjuYXcSrgSQ
	 QyA71zUZC+REp+VJzZF2IQa7Fp1rXLEsElAdsTbN7Zvb7nR+8BH6uNDWHPHHyQHl8cy2p
	 8Oh08PyBnXiaiqkQSzVw32pkQ66CKvjJ47TzVNAQ/QvkSsOTSy9iLLQ57uge/VySL02e4
	 D9j2WmzbFmJUkw5RujHig59T+yxtxTnB+9vKJVaMt8wkR3JjQO6eOdzTxJPDqTdbDTiEf
	 5mJEFiz11wANIFDDmhLZbKbZqyin8OrgVcT82Y5y3hzRBkmpwqOkjbAFTUxdaHpp0uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171783;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=vFNSdROK/QQPdqrr8onyZMSXHgtuOYR59talMX0RhT8=;
	b=reRj130ybrZeRKzb6pJkS45D0bBZVxyIImMgheBWNcX/oBdY0pjbR3eP1xiO7rxba3hu
	 KCH4pmdtrP6iqx63vGVfxV38cqTRYM2b4KNObmAne+vGLKKNknJjCi98tNieBSlf7QH7X
	 oIZC7GSqhFNaUbQLVZKFFsFVYugWkV0VrzaqRSZgIP90oiU6wFDY24yjodO/gXBDp/U93
	 ZxD+8nvjSoGvERdYZzSPQskn72TzwEp38yZz3T0p3O6fyL7f9WGvNRDHEeAl3ly0Iufnu
	 jFESkX/YvvcSZ6p99jyXMKOBaj0tYP05M+94e3gGbdqug2AJocp18I3npVhLJdAzKsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b="gF0r+r1/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DDD606A31F
	for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 04:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=gF0r+r1/
ARC-Seal: i=1; a=rsa-sha256; t=1798171740; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=SRsaAh6ahz8jdtIZ9PESVapq+Z6Tap+65pdVtFTBu4sKsn2EbNDYZ2rTxuUuyhvnWQjgdTw35p1Yf7HNlayarG0wng9pOw0Qtbg18EwZ6idsi4ukrig/7a0P/gkcBxTGLJzMUU18ch7M7J2HgUeKNKulvclCQlANCmPP9+RX09A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798171740; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=vFNSdROK/QQPdqrr8onyZMSXHgtuOYR59talMX0RhT8=; 
	b=Ie/DSJmdWnsz9uom0D2KezTDwrkEgaaPQ8R8mrC1jxxN5JKwaVoe/zER2D9YUS6nwFl3q8U1GfacF7edhxLJ8J+7WAPcG5rmC9MU342dphMcZINZ975tLDGYKQSWzBs8qj7+VHguTL9to5xGepup2WjhgPXapmQBR4FlZCHiUZg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=gF0r+r1/TZS+q5ECqLLUmCUuj7IyspGjLNuAptfcijpjzuTMV7cTTYhybRioG3t1YXEo12YlESbaBZE9dfCNBrW5VEmtR8sGwERwL967idVjjKD+pNrmLUX8iBNvBzyyP9UruNJrdMWjGo9UNCnQncOKhBBVvvcOVkASF4M7l/I=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=vFNSdROK/QQPdqrr8onyZMSXHgtuOYR59talMX0RhT8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798171736799923.0986506757556;
	Thu, 24 Dec 2026 20:08:56 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>
Subject: Re: [PATCH 5/6] crypto: skcipher - Remove struct skcipher_alg_common
Date: Thu, 24 Dec 2026 20:08:49 -0800
Message-ID: <20261225040850.29649-5-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223230218.34649-6-ebiggers@kernel.org>
References: <20261223230218.34649-1-ebiggers@kernel.org> <20261223230218.34649-6-ebiggers@kernel.org>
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

On Wed, Dec 23, 2026 at 03:02:17PM -0800, Eric Biggers wrote:
> Fold struct skcipher_alg_common directly back into struct skcipher_alg.
> Update inline helper functions accordingly.

This looks straightforward.

Reviewed-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com> # arm64

Thanks
Laveesh

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798255847;
	b=xiC7GkFDB7yiRbPDLt5wk+DokWPjTwmgk9/3bFoajAwltIFZH6ihf6NRwBo4q91DDy1G
	 o8J5ZFuQ9BKTjF1JppiKydP5IiUPepxpKbF3CrhXwQnMHym2iyXVn9XIdNAXsgYAdqfvD
	 aHRFfTymBHeZ6BVlNh7fPR9U4uVxFHrWYaGZZUAReou2XHHeDM9NPbHFzNMRzoDUO8b6f
	 lEPcj1RXYbVnp20Kmy+lBzYJXshWeDWe9vTpRXlNRk/UR0TtHMBhfHktmoUqwoKnptEMm
	 aIzlA7NxRAO80tdIc4Uy2ySc8tu8vU1OgyL83qPOd1ub7ICAQgepq+jQrbnfFrp1+tQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255847;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=hxARSoYCLMWL0Ias+7EDAa2uY6iPR3M8RSlJoBFjMVM=;
	b=0W4OMFI4SxobRhUWcyTmsJ9PD/vNKMDs891g8so6dTtnCzuMhJJqsTZZGjggFExBo5bV
	 +z3ETwNYwdHAZmulqJtr3hAotazAGBi0lJF9qxT1+IMzRcjQadbHx1AwQMkuOhiNoSohX
	 ge/sKfbAjt/im8T7m9E7w6JWwSQ6uCEq03XkFowUiEMOSV3w5jNw6+fY0c7fh8dihRuDD
	 3hDDH3ZZcvcYgDqu4yfH1WDXNtp5te4FqIu0Q5h2cpBM92fbKIyHca4QCVDukeb0HfNHW
	 NMZ+jqvmDy1JkJk5v5osl9IDf/V44JlBqd6/OnjmPkKc5rTJkGvHF0xxEOTU+IG8Upw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=d3np81Tx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C70606A31F;
	Sat, 26 Dec 2026 03:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=d3np81Tx
ARC-Seal: i=1; a=rsa-sha256; t=1798255835; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ewwINHisr0WmEHHBW+I8kpDv4S+i6zCsuhssadS5cEi17GJ3xk4lkl8xNZAChWKodBSnBgglQPDJ9FJLjUsR8r1FwFxpsqPWJrgOBh3oY0tOuqB2GvsaHRn8DlLo1gYJUGVtPhL6feeBspdLQ48tPQlIY8EOtZmbBZPpwPWnZo8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798255835; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=hxARSoYCLMWL0Ias+7EDAa2uY6iPR3M8RSlJoBFjMVM=; 
	b=MZ0Ahdz+oaTcv/NQvxnEqQDML581Xh2i03EdLFiCuVevr53Qdq8thu31tLCdG9iSzfkpxCGIh/CqE6GaQAdNFWU7WJsqQFhTlejV7x7I73xMXO6FBRe/baBwdxkpQoqfzAc/qvQ2lgbtjFBn7A8bXlbI461LJyxYdZZgiqgu+8M=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=d3np81TxBtqZsIiiNMt7aVkcV74ZMYjM+14wAOi4VllV93jj9FsXfrC/zr+pvPXYfD9dRaTHgHlBHHzTP8ZAP0xnDP0ST2g0kReWWUiLdpsNkoVMclBMaTpI0Zy/S7+5gnKsH3zvm0xEL+ntde0/t+ymnXHVPNxdE9iW4lQbarU=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=hxARSoYCLMWL0Ias+7EDAa2uY6iPR3M8RSlJoBFjMVM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798255832764726.8525802779286;
	Fri, 25 Dec 2026 19:30:32 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Michael Auer <mick@yoxcu.de>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	David Howells <dhowells@redhat.com>,
	Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	"David S . Miller" <davem@davemloft.net>,
	Maximilian Stahlberg <maximilian.stahlberg@uni-bremen.de>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH 0/2] X.509: Accept a certificate with an empty subject
Date: Fri, 25 Dec 2026 19:30:29 -0800
Message-ID: <20261226033029.72042-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220120240.2485763-1-mick@yoxcu.de>
References: <20261112074246.99421-1-laveeshb@laveeshbansal.com> <20261220120240.2485763-1-mick@yoxcu.de>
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

Hi Michael

> and iwd now completes PEAP on that network,
> also on autoconnect.

Thanks for testing this on a real network. It is good to know it fixes
a second eduroam server.

Just FYI -- the series was applied before your message so your Tested-by
is not in the commit. The fix is now in mainline as de540915632c and is
tagged for stable.

Thanks
Laveesh

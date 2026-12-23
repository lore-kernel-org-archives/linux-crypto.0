Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798066266;
	b=LZJgMxa7UY5w9vAi2oQOPNKtiNx+vgu9XvJsL8Y90IWms7qkRhcYlndAHf3duREvxeO6
	 AoVCKRcL6hN0xMZ0v8OltzgRUvpdPCIVa/PN7yvaPxdP0EwgeMYGCCKAUWdhWKaTHgRIw
	 rxV8caw6xLCZUFO+EIUHExjCvRc+vqXCWheyQZCSuY3qZm7iWfEIl7beSiZo5xW6Q0Uq4
	 GxkqnYLR8uvwEs3ufgg5SDP+XE7z2Tjs1BqNAxWhhX1v/7hqOaP5A64c+TlZ7lXnSVlcf
	 LbnRoUUXL9Zw0XEtKaLCjRS3kJE4SKjJn16YA063veeuy1edkMgenrexldYDtOHORXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066266;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=e1C5Uu4VH8Mnz2jYXi/Wp1cnu+xWffAA2QaVRy2hc8g=;
	b=YBJyYenuCbeu/18hJwl7Db+gq0FsI2Aj7Paa24yAj9aa6lXx4YE9MFgQ58YzMndwNTYm
	 +mGXh7Cv106jCz5bCb4uzF+CDYZZDDLERsdZS3RFv02UM1+x7RopH2e12ems4r6KU9EXD
	 FMbFjGFs04wWr6Vy5QJibysiZiKOVWO3t/Lz2D5NS3IVv7/8h+zkcEZlJhj8flJ/Ml3ed
	 z3h2Vt4x2iquXYt0OBcHAw3MJOCZ3am+nTb3cnno/9l0kH8S24lG916KBMZNWKOYR3wQq
	 lf9K7qrenC4uZaKhiEcN8Y1yizf4IHCV9JGsWJgxAIbBxVcgiF6vUbYQ2iir0rveddw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=bewbK2tb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD35B606A31A;
	Wed, 23 Dec 2026 22:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD35B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=bewbK2tb
ARC-Seal: i=1; a=rsa-sha256; t=1798066262; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=JWowZuPEPJNQcBNXzC4wSFBTdsOXVND2e32zwjdej1aUbZnaRc85i+1RZ+B0HmqQWwCdcX676UB08at/k34qGHVOV0p77lpZxHpGTLqApT0MVbIdV2K0cKrQuxmb/ykr2ff+Bu5nzyktm3BxlqxZPqE7fyZbNdvc3+wz8yjqRRI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798066262; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=e1C5Uu4VH8Mnz2jYXi/Wp1cnu+xWffAA2QaVRy2hc8g=; 
	b=moguBpTxCkEWDngAMfqTb38D7YHQ7EK72hS3IjSv6zr9qixc55SPhPk6siak5nCyRbWKXiNZ3b2BMe2G993yIN7uwEmvZnG1oLjA135E7f/lHjqLYFa9gtEq57dQ80tCLJQXGIz5SGDB/CZ7GosIFoUigFFuZAjsS2PcnV11igc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=bewbK2tb05IE2DUUVSXPFXfxsGYVKjau+Awb6/F6rzWzZfd8AEUPpibfSmCj/bp8Tau6CYBl9euI1A+DmlViEZAnuGKzQC1yFYBMN2PiVRXRXtebSIPSIQRq4vjee551zQEjByHWTNskZslEZ4r9s0iH8H+gBvXaXD4zxdPsyoA=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=e1C5Uu4VH8Mnz2jYXi/Wp1cnu+xWffAA2QaVRy2hc8g=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798066259090245.8436518380115;
	Wed, 23 Dec 2026 14:50:59 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Maximilian Stahlberg <maximilian.stahlberg@uni-bremen.de>
Cc: David Howells <dhowells@redhat.com>,
	Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] X.509: empty Subject DN causes asymmetric-key import to fail with EBADMSG
Date: Wed, 23 Dec 2026 14:50:52 -0800
Message-ID: <20261223225052.75322-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <9b05b89cf296b8a6392bbe6327228c1bc2f05c49.camel@uni-bremen.de>
References: <1792415827.617107.161936276@otrs.zfn.uni-bremen.de> <9b05b89cf296b8a6392bbe6327228c1bc2f05c49.camel@uni-bremen.de>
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

Hi Maximilian

I have fixed this bug. The fix is in mainline:
commit de540915632c ("crypto: asymmetric_keys/x509 - Accept a
certificate with an empty subject")

Here is the patch thread for reference:
https://lore.kernel.org/all/20261112074246.99421-1-laveeshb@laveeshbansal.com/

If you get a chance to try it, I'd love to know if this fixed
your scenario.

Thanks
Laveesh

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893353;
	b=RwcoRvEbulwVYPHux908q2w80xofGRU1J6DdqcK0dqW22naRs7YNoHmlRgleIon2PCnt
	 F2KbyKeUUSAVe9OrJt9KByXAZebvFr8PSlsclOfmGfV68ImjfzIZYvWtgoZ3G2XvMuvGS
	 uP5ZT5jwemr+Hi1gX2QgMQ4dALvC8Q5c0DjfCcyo5NWYU99TQWq2HDh6NkQ9Vf59CfhvS
	 HYPGdAN8eTx4hmC5BtN7NlfpnNL/MK+oMBuaLjDkZtxPGeCNO1u4Rercxsf+xwWyWaYAO
	 T7HzfsJMQ7u8RiG2Yz5qHvASJuIfSd1Llap6S+4w2UcfNEKe65SuvK3tzf4dT/ynZBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893353;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RtABKnXzL2g5gk6eARACN+K5L3NlmbUOxzWMsgfzMBc=;
	b=Pr3r1doTUZKS73Ssc/slPJh3D4d23jgTxnDiErYJEpw+EDR08SuPmYCSDTL1lc2vzFs3
	 TqbWMEr0JR5yThf686cMnej6Z3ph9yBdCfAPp/ifhMArNwnT74tWFvfX/neR/AFqV12Hx
	 fz9sKQL0XORdah9nnx0qnYPRDm0bpV52kO+wIaZn+9u8ccabJ1eqttcjkoXiklpZHhKYD
	 lyHWr6T/gM8NRIr1koU3EMS42YipUD4b7u1lY4x3XdltwNi1n6gFBMqX/Xp3vUAJI61nk
	 cvTGYNTPEsqoPSS8n+TXcn+R38D1qRJ0kk5MFUIpOPCDFWkULhVJYdyr7X+aFKbbylw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17A36606A32E;
	Thu, 10 Dec 2026 09:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A36606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id D779C24282A;
	Thu, 10 Dec 2026 10:02:30 +0100 (CET)
Date: Thu, 10 Dec 2026 10:02:29 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Ashish Kalra <Ashish.Kalra@amd.com>, 
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>, Vasant Hegde <vasant.hegde@amd.com>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"David S . Miller" <davem@davemloft.net>, Tom Lendacky <thomas.lendacky@amd.com>, 
	Michael Roth <michael.roth@amd.com>, Borislav Petkov <bp@alien8.de>, linux-coco@lists.linux.dev, 
	iommu@lists.linux.dev, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] crypto/ccp: Complete SNP shutdown cleanup if IOMMU
 reclaim fails
Message-ID: <axpqiYm5H-K3xFID@8bytes.org>
References: <cover.1796672218.git.ashish.kalra@amd.com>
 <a36b36be7c5a26cf681d68a7b03e8e56be7af508.1796672218.git.ashish.kalra@amd.com>
 <axpn1Mz5h9Jzn24g@gondor.apana.org.au>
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
In-Reply-To: <axpn1Mz5h9Jzn24g@gondor.apana.org.au>

On Thu, Dec 10, 2026 at 04:50:28PM +0800, Herbert Xu wrote:
> Acked-by: Herbert Xu <herbert@gondor.apana.org.au>

Thanks, Herbert. Applied this one as well.

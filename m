Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069336;
	b=EU7nllTHq8WnKxxHhxLTtPwjENw+ZNlIGhHSa2TLhTsUA/65eeIh6ELSCJUyvS5YDbZX
	 e9is85iOpgPpigjPMYxSo6F4TReNw9E3Y5foqVbvnxe4OK0+arr1hobcJ2LiTuetNMLBs
	 sBuyN3XXsJBsyvhxFqzsmRvoOhoR1y/XV6W77b0fgfJrAffrVNnLEGh6uPdZSMb90b/xn
	 71No3lHRuVwn2v4SrS0dVAgk6NhRBIwacKJygOJhYouwBb7A/TZYEr3fhqnBGiLIcZyqQ
	 cWbT7MtEP2wtMgc+Uis429vJOC9qPyzYqSSLnFVf2yxs3k72uM7iTDYc+PQ4tMkKs1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069336;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IHT7YnEg4+FWpzrT7NRLZ2ruzS3nxDaUBkbf0v1rf8w=;
	b=elV1ORm1+ch6Y+CMw+2scF4h4SD4PyQYSF1bf1H8NPpgeqUGtKbeBXUlaV0uQ8xbAnTJ
	 aXUm5B7jfaXX65bsUrpusk4BmKW/XBlIgJ68mE5MOEmpoeyUONltwWwNwVwKsLGfFuzR4
	 1q9XQHHji3Le91CRUgxUN8PQFmL8ExeoSXJp8L7rrQ1xnYNyVNSZ6Bf7xkg9zk51u2NRS
	 OCfl1NBIHGolcdUGmxro9ecMDbSaNi1wUJL4h2d7X2hclhKJlq23Bsa++FDjuIz8aq17h
	 /jWI0ToUpWuKNi7NCdLUaJIXr3BtnIgfGFGOBTNuCcruoOkpVFFLVjo9Pr8iCmYrmhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V251Dy8g;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B79606A31A;
	Mon, 30 Nov 2026 20:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V251Dy8g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796069336; x=1827605336;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=IHT7YnEg4+FWpzrT7NRLZ2ruzS3nxDaUBkbf0v1rf8w=;
  b=V251Dy8gmmlhk7uZjCgd02v0JLOqOS896PkzV9QJFt/Y1ZzFmEizZI3G
   f+fgEfDDYRbsnHxn7ApeMQdraWKBltlhB5PPZKCBGf4kjLZKgcWCkHQPb
   84t+L4zZSW9QoxmPUneoPuvJfXTifuruDUl6nKAODy6oNsUEyu62Istl4
   o6hwj2gF8HpnQ+KsdLp19moD0QEQ5z0zIoOCkWdgLSsCrRYN5WoPZeX2o
   RWmGiMatXm50z6qFLzqUJUIG2f/QEyRQuXq+zD9jkab4BnmJPlwRlt8vu
   bdBs+uSitrtYfGT9z3MWgg4XU5vHz1el8bOpSjcVQmpr9+3yhFcP8Aicp
   A==;
X-CSE-ConnectionGUID: /YKWRf0CTCm3zJUzM05yAg==
X-CSE-MsgGUID: JzeZF02yTlGBBXxfw9JUEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4824793"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4824793"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 12:08:55 -0800
X-CSE-ConnectionGUID: NTESMBP1QH6XFcixYcxA4A==
X-CSE-MsgGUID: ufN3R2BkSb2wlmYdys9qZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13517774"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa001.fm.intel.com with ESMTP; 30 Nov 2026 12:08:55 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Fenghua Yu <fenghua.yu@intel.com>,
	Dan Williams <djbw@kernel.org>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	Kristen Accardi <kristen.c.accardi@intel.com>,
	dmaengine@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 00/17] [PATCH 00/17] dmaengine: idxd: fixes found by an in-kernel polling client
Date: Mon, 30 Nov 2026 12:02:39 -0800
Message-ID: <20261130200239.1903301-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <atZq_eCNCmdlrEU8@SMW015318>
References: <20261019150630.4026341-1-daniel1.byrne@intel.com> <atZq_eCNCmdlrEU8@SMW015318>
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

On Mon, 19 Oct 2026 19:09:49 +0000, Frank Li wrote:
> where the link, I can't find at
>
> https://lore.kernel.org/all/?q=io_uring%3A+DMA-engine+copy+offload+for+buffered+file+I%2FO
>
> Frank

Hi Frank,

I haven't posted it quite yet. But it will apply on top of this series
and the polled-status series, so I sent those out first. v2 of this
series is split into three. The first two are posted:

https://lore.kernel.org/r/20261130194721.1900266-1-daniel1.byrne@intel.com
https://lore.kernel.org/r/20261130195203.1901143-1-daniel1.byrne@intel.com

The third follows. For the offload engine, I'll link back here when it
is posted.

Thanks,
Daniel

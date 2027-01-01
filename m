Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823238;
	b=UFAr2UoQl+YIOGJiY5l9IYwTMJY0uf7+9Prrd5xrFyvbFiFT0S0QlXCKdIPqZ5wsLOf2
	 OJfOH62L/25AG2lTNDH88eEXVo+YKlRmmqzE9SqFPXRJudlC4c8DYBVNocKQ+6CTycW92
	 YhigDUODu2qZ4Fe5UoIlAutG9udCj+thlbTlbkaf7yslm42T1h3YtInIc+K1H78RBNLbD
	 VJpdO4EdIrJkUEH+/gbRkyYdZv48qbTkbOUtt2c76RdqZ3nHocxIokwNiGnhGswWu+fel
	 6hY9h3sSN/6GHcaf3XHgoXVtFmj5RElhZ2WghPrtV2brMVffjuoBgo/YyYpMRxUboyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823238;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=v22hM5buxzH25OWpXvSalT6YwPb8ANf0IbauaCEhnjo=;
	b=fUZq0KcIESAaE8i6wQM7DxRf5ia5JkMpPfSu++mySdPJ0BezSgj6cr493ZW1BuStFjhA
	 n2p8Xl6POG+PjNP+ldpvBcXkW5/3hum2kYF4RgF99IGzooFTjqIAiBSIM7ZpERxn6Sj7l
	 MR6AVUMBMi8aFHLZRPMuHwl0hrOo5RUy7ObKOnZUwN0C2cSKFJIbtEeUWpk+sWbglV40r
	 OPLNuEvaMpY4Ar9SX1ZBjBvFAGkXzD8WUxOm329lFizSkkJu+H7QVrciRlVWHJGwHYzNg
	 VZWFf3tvmbu6KU9HfWkZwHysivKeLrZFXgGbOvP456sPeun1PBZcFI7mzzG6NIH/DLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jD5MO8n8;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D399606A683
	for <linux-crypto@vger.kernel.org>; Fri,  1 Jan 2027 17:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D399606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jD5MO8n8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798823239; x=1830359239;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=v22hM5buxzH25OWpXvSalT6YwPb8ANf0IbauaCEhnjo=;
  b=jD5MO8n8fcnoizcgjCUX6cDK66IH6ENC/MLBaoXUhm1IGvijNM5HgalP
   n215TG+sWcw3uZa0Xn5/ITz9ZPFt9w0C6iPbmwGzN5be66jdu64kffQYk
   P1VXoce7IHs3G7WPjhv0ukFxnlslc2DChx2ISH94SC+PAD7OmRsGS3xV3
   TRfunbywlJ+rhMUj7Fi0/EpdMdNT9z0V9+UUCRQDXPEQRN2TIfwp453WB
   0h9Llb/y4odwnjiC7A51RegWkZ2Ui4uWSDV7x4clFZDNaTBsWNEfwfzVe
   6ZEkuVquyrbJKI9lnBZtR7mFJpTx9j1qpg57ZF6bfoOFKH8EY/AIuNWbW
   Q==;
X-CSE-ConnectionGUID: is06IK0nQYCRcfxiqLnHNQ==
X-CSE-MsgGUID: XJ8QIb1XQxegsLRt8XrR8g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7683144"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7683144"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 09:07:18 -0800
X-CSE-ConnectionGUID: cabqbHOkSOG92QNF2LVNyQ==
X-CSE-MsgGUID: VAHMTfUcQL+OaDTxqq6Apw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="17776674"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 01 Jan 2027 09:07:16 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjg5x-000000003jd-2gER;
	Fri, 01 Jan 2027 17:07:13 +0000
Date: Sat, 2 Jan 2027 01:06:55 +0800
From: kernel test robot <lkp@intel.com>
To: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	"Jason A. Donenfeld" <Jason@zx2c4.com>
Subject: Re: [PATCH crypto 3/3] crypto: x86 - fold GHASH and POLYVAL tails
 into the last reduction
Message-ID: <20270102010206.s1WsLoAO-lkp@intel.com>
References: <20261227233104.250660-4-Jason@zx2c4.com>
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
In-Reply-To: <20261227233104.250660-4-Jason@zx2c4.com>

Hi Jason,

kernel test robot noticed the following build errors:

[auto build test ERROR on herbert-cryptodev-2.6/master]
[also build test ERROR on herbert-crypto-2.6/master v7.4]
[cannot apply to ebiggers/libcrypto-next ebiggers/libcrypto-fixes linus/master next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Jason-A-Donenfeld/crypto-x86-require-SSSE3-for-PCLMULQDQ-GHASH/20261228-003102
base:   https://git.kernel.org/pub/scm/linux/kernel/git/herbert/cryptodev-2.6.git master
patch link:    https://lore.kernel.org/r/20261227233104.250660-4-Jason%40zx2c4.com
patch subject: [PATCH crypto 3/3] crypto: x86 - fold GHASH and POLYVAL tails into the last reduction
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20270102/20270102010206.s1WsLoAO-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102010206.s1WsLoAO-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102010206.s1WsLoAO-lkp@intel.com/

All errors (new ones prefixed by >>):

>> lib/crypto/tests/ghash_kunit.c:69:12: error: use of undeclared identifier 'test_buf'
      69 |         u8 *end = test_buf + TEST_BUF_LEN;
         |                   ^
>> lib/crypto/tests/ghash_kunit.c:69:23: error: use of undeclared identifier 'TEST_BUF_LEN'
      69 |         u8 *end = test_buf + TEST_BUF_LEN;
         |                              ^
   2 errors generated.
--
>> lib/crypto/tests/polyval_kunit.c:96:12: error: use of undeclared identifier 'test_buf'
      96 |         u8 *end = test_buf + TEST_BUF_LEN;
         |                   ^
>> lib/crypto/tests/polyval_kunit.c:96:23: error: use of undeclared identifier 'TEST_BUF_LEN'
      96 |         u8 *end = test_buf + TEST_BUF_LEN;
         |                              ^
   2 errors generated.


vim +/test_buf +69 lib/crypto/tests/ghash_kunit.c

    60	
    61	/* Test the one-shot interface with doing the update interface a single byte at
    62	 * a time. The input data is always right next to the unmapped guard page, to
    63	 * make sure that ghash() isn't reading too much, and to test alignments.
    64	 */
    65	static void test_ghash_partial_stride(struct kunit *test)
    66	{
    67		u8 expected[GHASH_BLOCK_SIZE], actual[GHASH_BLOCK_SIZE];
    68		const size_t max_len = 16 * GHASH_BLOCK_SIZE;
  > 69		u8 *end = test_buf + TEST_BUF_LEN;
    70		struct ghash_ctx ctx;
    71	
    72		rand_bytes(end - max_len, max_len);
    73		for (size_t len = 0; len <= max_len; len++) {
    74			u8 *data = end - len;
    75	
    76			ghash_init(&ctx, &test_key);
    77			for (size_t i = 0; i < len; i++)
    78				ghash_update(&ctx, data + i, 1);
    79			ghash_final(&ctx, expected);
    80			ghash(&test_key, data, len, actual);
    81			KUNIT_ASSERT_MEMEQ_MSG(test, actual, expected, sizeof(actual),
    82					       "len=%zu", len);
    83		}
    84	}
    85	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
